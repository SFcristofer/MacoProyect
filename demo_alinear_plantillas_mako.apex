// Alinea las plantillas Mako con la plantilla "Standard" del paquete, que si funciona en movil.
// Dos cosas criticas que estaban sin poner:
//   - Description_Language_1: la lista "Order Types" muestra la DESCRIPCION, no el nombre.
//     Sin descripcion no hay nada que dibujar y la plantilla no aparece.
//   - Compute_Price = 0: la plantilla no calculaba precios. Por eso salian en cero.

Map<String, String> descripciones = new Map<String, String>{
  'Mako Pedido' => 'Mako Pedido',
  'Mako Cotización' => 'Mako Cotización'
};
Map<String, Decimal> orden = new Map<String, Decimal>{
  'Mako Pedido' => 20,
  'Mako Cotización' => 21
};

List<cgcloud__Order_Template__c> plantillas = [
  SELECT Id, Name FROM cgcloud__Order_Template__c WHERE Name LIKE 'Mako%'
];
for (cgcloud__Order_Template__c t : plantillas) {
  t.cgcloud__Description_Language_1__c = descripciones.get(t.Name);
  t.cgcloud__Description_Language_2__c = descripciones.get(t.Name);
  t.cgcloud__Sort__c = orden.get(t.Name);
  t.cgcloud__List_Option__c = 'Flat List';
  t.cgcloud__Compute_Price__c = '1';
  t.cgcloud__Use_Built_In_Pricing__c = 'Yes';
  t.cgcloud__Generate_Pricing_Information__c = 'Yes';
  t.cgcloud__Price_Type__c = 'factory';
  t.cgcloud__Sync_Options__c = 'No';
  t.cgcloud__Barcode_Scan_Behavior__c = 'SelectIncrease';
  t.cgcloud__Product_Selector_Groups__c = 'All';
}
update plantillas;
System.debug('PLANTILLAS_ALINEADAS=' + plantillas.size());

for (cgcloud__Order_Template__c t : [
  SELECT Name, cgcloud__Description_Language_1__c, cgcloud__Sort__c, cgcloud__Compute_Price__c,
         cgcloud__List_Option__c, cgcloud__Price_Type__c, cgcloud__Mobility_Relevant__c
  FROM cgcloud__Order_Template__c WHERE Name LIKE 'Mako%'
]) {
  System.debug('OK ' + t.Name + ' desc=' + t.cgcloud__Description_Language_1__c
    + ' sort=' + t.cgcloud__Sort__c + ' computePrice=' + t.cgcloud__Compute_Price__c
    + ' lista=' + t.cgcloud__List_Option__c + ' priceType=' + t.cgcloud__Price_Type__c);
}
