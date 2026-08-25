// Agrupa los productos de la demo por categoria, para que la pantalla de captura
// muestre encabezados de grupo en vez de una lista plana.
// En CG Cloud una categoria es un Product2 con Product_Level = 'Category' y la
// plantilla "Product Group". El producto la referencia en Criterion 1.

cgcloud__Product_Template__c grupoTpl = [
  SELECT Id FROM cgcloud__Product_Template__c
  WHERE Name = 'Product Group' AND cgcloud__Sales_Org__c = '0001' LIMIT 1
];

// codigo -> nombre visible
Map<String, String> catalogo = new Map<String, String>{
  'CAT-CONEX' => 'Conexiones y Adaptadores',
  'CAT-NIPLE' => 'Niples y Tapones',
  'CAT-SELLO' => 'O-Rings y Empaques',
  'CAT-REDUC' => 'Reducciones',
  'CAT-INSTR' => 'Instrumentacion',
  'CAT-OTROS' => 'Otros Productos'
};

// Se reutilizan las categorias que ya existan
Map<String, Product2> categorias = new Map<String, Product2>();
for (Product2 p : [
  SELECT Id, Name FROM Product2 WHERE Name IN :catalogo.keySet() AND cgcloud__Product_Level__c = 'Category'
]) {
  categorias.put(p.Name, p);
}

List<Product2> aCrear = new List<Product2>();
for (String codigo : catalogo.keySet()) {
  if (!categorias.containsKey(codigo)) {
    aCrear.add(new Product2(
      Name = codigo,
      ProductCode = catalogo.get(codigo),
      IsActive = true,
      cgcloud__Product_Level__c = 'Category',
      cgcloud__Product_Template__c = grupoTpl.Id,
      cgcloud__Description_1_Language_1__c = catalogo.get(codigo),
      cgcloud__Description_1_Language_2__c = catalogo.get(codigo),
      cgcloud__Short_Description_Language_1__c = catalogo.get(codigo),
      cgcloud__Consumer_Goods_Product_Code__c = codigo
    ));
  }
}
if (!aCrear.isEmpty()) { insert aCrear; }
for (Product2 p : aCrear) { categorias.put(p.Name, p); }
System.debug('CATEGORIAS_CREADAS=' + aCrear.size() + ' TOTAL=' + categorias.size());

// --- Clasificar los productos del surtido por su descripcion ---
Set<Id> ids = new Set<Id>();
for (AssortmentProduct ap : [
  SELECT ProductId FROM AssortmentProduct WHERE Assortment.Name = 'Surtido Mako Centro Prueba'
]) {
  ids.add(ap.ProductId);
}

List<Product2> aActualizar = new List<Product2>();
Map<String, Integer> conteo = new Map<String, Integer>();
for (Product2 p : [
  SELECT Id, Name, cgcloud__Description_1_Language_1__c FROM Product2 WHERE Id IN :ids
]) {
  String d = (p.cgcloud__Description_1_Language_1__c == null ? '' : p.cgcloud__Description_1_Language_1__c).toUpperCase();
  String cat;
  if (d.contains('ORING') || d.contains('EMPAQUE')) {
    cat = 'CAT-SELLO';
  } else if (d.contains('MANOMETRO')) {
    cat = 'CAT-INSTR';
  } else if (d.contains('REDUCC') || d.contains('REDUCCION') || d.contains('RED CAMP')) {
    cat = 'CAT-REDUC';
  } else if (d.contains('NIPLE') || d.contains('TAPON') || d.contains('TUERCA')
             || d.contains('TORNILLO') || d.contains('BARRIL')) {
    cat = 'CAT-NIPLE';
  } else if (d.contains('RACOR') || d.contains('ADAPTADOR') || d.contains('CONEXION')
             || d.contains('CONEX') || d.contains('ESPIGA') || d.contains('CODO')
             || d.contains('BRIDA') || d.contains('UNION') || d.contains('PASAMURO')
             || d.contains('ALARGADOR')) {
    cat = 'CAT-CONEX';
  } else {
    cat = 'CAT-OTROS';
  }
  conteo.put(cat, (conteo.get(cat) == null ? 0 : conteo.get(cat)) + 1);
  aActualizar.add(new Product2(
    Id = p.Id,
    cgcloud__Criterion_1_Product__c = categorias.get(cat).Id,
    cgcloud__Product_Level__c = 'Product'
  ));
}
update aActualizar;
System.debug('PRODUCTOS_CLASIFICADOS=' + aActualizar.size());
for (String c : conteo.keySet()) {
  System.debug('  ' + catalogo.get(c) + ' = ' + conteo.get(c));
}
