// Prepara el catalogo de productos para la demo movil de CG Cloud.
//   1. Marca los productos con la Sales Org 0001 (sin esto el movil no los baja)
//   2. Rellena los campos que la app muestra en la ficha: descripcion, codigo, codigo corto, GTIN
//   3. Crea la condicion de precio (la app NO usa el Pricebook estandar, usa condiciones)
//   4. Los mete en el surtido "Surtido Mako Centro Prueba"
// Los precios salen del pricebook "TIENDA CONTADO" de la org, no son inventados.
// Los GTIN si son sinteticos: prefijo 299, reservado para uso interno, no colisiona con GTIN reales.

Integer CUANTOS = 30;
String PRICEBOOK = 'TIENDA CONTADO';
String SURTIDO = 'Surtido Mako Centro Prueba';

// --- candidatos: activos, con precio real, repartidos por el alfabeto ---
List<PricebookEntry> pbes = [
  SELECT Product2Id, UnitPrice, Product2.Name, Product2.ProductCode
  FROM PricebookEntry
  WHERE Pricebook2.Name = :PRICEBOOK
    AND UnitPrice > 0
    AND Product2.IsActive = true
    AND Product2.ProductCode != null
  ORDER BY Product2.Name
  LIMIT 3000
];
System.debug('CANDIDATOS=' + pbes.size());

Integer paso = Math.max(1, pbes.size() / CUANTOS);
Map<Id, Decimal> precioPorProducto = new Map<Id, Decimal>();
Map<Id, PricebookEntry> elegidos = new Map<Id, PricebookEntry>();
for (Integer i = 0; i < pbes.size() && elegidos.size() < CUANTOS; i += paso) {
  PricebookEntry p = pbes[i];
  if (!elegidos.containsKey(p.Product2Id)) {
    elegidos.put(p.Product2Id, p);
    precioPorProducto.put(p.Product2Id, p.UnitPrice);
  }
}

// --- los 5 que ya estaban en el surtido tambien necesitan arreglo de datos ---
Set<Id> yaEnSurtido = new Set<Id>();
for (AssortmentProduct ap : [SELECT ProductId FROM AssortmentProduct WHERE Assortment.Name = :SURTIDO]) {
  yaEnSurtido.add(ap.ProductId);
}
for (PricebookEntry p : [
  SELECT Product2Id, UnitPrice, Product2.Name, Product2.ProductCode
  FROM PricebookEntry
  WHERE Pricebook2.Name = :PRICEBOOK AND Product2Id IN :yaEnSurtido
]) {
  elegidos.put(p.Product2Id, p);
  precioPorProducto.put(p.Product2Id, p.UnitPrice);
}
System.debug('ELEGIDOS=' + elegidos.size());

// --- 1 y 2: datos maestros ---
// La Sales Org del producto NO se escribe: es formula sobre el Product Template.
// El template "Product" es el que lleva Sales Org 0001, que es la del promotor.
cgcloud__Product_Template__c plantilla = [
  SELECT Id FROM cgcloud__Product_Template__c
  WHERE Name = 'Product' AND cgcloud__Sales_Org__c = '0001' LIMIT 1
];
// OJO: en esta org los datos vienen invertidos. Name trae el codigo y ProductCode trae la
// descripcion. Se respeta como esta y se rellenan los campos CG con el significado correcto.
List<Product2> aActualizar = new List<Product2>();
Integer seq = 100000000;
for (Id pid : elegidos.keySet()) {
  PricebookEntry p = elegidos.get(pid);
  String codigo = p.Product2.Name;
  String descripcion = p.Product2.ProductCode;

  // GTIN sintetico EAN-13 con digito de control valido
  String base = '299' + String.valueOf(seq++).leftPad(9, '0');
  Integer suma = 0;
  for (Integer i = 0; i < 12; i++) {
    Integer d = Integer.valueOf(base.substring(i, i + 1));
    suma += (Math.mod(i, 2) == 0) ? d : d * 3;
  }
  Integer control = Math.mod(10 - Math.mod(suma, 10), 10);
  String gtin = base + String.valueOf(control);

  aActualizar.add(new Product2(
    Id = pid,
    cgcloud__Product_Template__c = plantilla.Id,
    cgcloud__Description_1_Language_1__c = descripcion.length() > 80 ? descripcion.substring(0, 80) : descripcion,
    cgcloud__Short_Description_Language_1__c = codigo,
    cgcloud__Consumer_Goods_Product_Code__c = codigo,
    cgcloud__Product_Short_Code__c = codigo.length() > 18 ? codigo.substring(0, 18) : codigo,
    cgcloud__GTIN__c = gtin,
    cgcloud__Product_Type__c = 'Commodity',
    cgcloud__State__c = '1'
  ));
}
update aActualizar;
System.debug('PRODUCTOS_ACTUALIZADOS=' + aActualizar.size());

// --- 3: condiciones de precio ---
cgcloud__Condition_Template__c tpl = [
  SELECT Id FROM cgcloud__Condition_Template__c
  WHERE Name = 'ProductPrice' AND cgcloud__Sales_Org__c = '0001' LIMIT 1
];
delete [SELECT Id FROM cgcloud__Product_Condition__c WHERE cgcloud__Product__c IN :elegidos.keySet()];
List<cgcloud__Product_Condition__c> condiciones = new List<cgcloud__Product_Condition__c>();
for (Id pid : elegidos.keySet()) {
  condiciones.add(new cgcloud__Product_Condition__c(
    cgcloud__Condition_Template__c = tpl.Id,
    cgcloud__Product__c = pid,
    cgcloud__Value__c = precioPorProducto.get(pid).setScale(2),
    cgcloud__Valid_From__c = Date.newInstance(2026, 1, 1),
    cgcloud__Valid_Thru__c = Date.newInstance(2099, 12, 31),
    cgcloud__Price_Type__c = 'factory',
    cgcloud__Price_List_Type__c = 'WS1999'
  ));
}
insert condiciones;
System.debug('CONDICIONES_CREADAS=' + condiciones.size());

// --- 4: al surtido ---
Assortment elSurtido = [SELECT Id FROM Assortment WHERE Name = :SURTIDO LIMIT 1];
List<AssortmentProduct> nuevos = new List<AssortmentProduct>();
for (Id pid : elegidos.keySet()) {
  if (!yaEnSurtido.contains(pid)) {
    nuevos.add(new AssortmentProduct(AssortmentId = elSurtido.Id, ProductId = pid));
  }
}
insert nuevos;
System.debug('AGREGADOS_AL_SURTIDO=' + nuevos.size());
System.debug('TOTAL_EN_SURTIDO=' + [SELECT COUNT() FROM AssortmentProduct WHERE AssortmentId = :elSurtido.Id]);
