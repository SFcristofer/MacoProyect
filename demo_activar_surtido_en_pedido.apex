// Dos causas encontradas en la auditoria, ambas del mismo problema:
// el pedido no tenia de donde sacar productos.
//
// 1. La configuracion de sincronizacion del objeto Assortment tenia
//    Only_Metadata_Needed = true: al dispositivo bajaba la estructura de la tabla,
//    pero NUNCA los registros del surtido.
//
// 2. Las plantillas Mako no declaraban ninguna fuente de productos:
//    Sales_Document_Assortment = false, Customer_Selling_Assortment = false y
//    Listing_Finding = None. Sin fuente declarada no hay catalogo que ofrecer.
//    (La plantilla "Standard" del paquete usa listing, por eso tampoco servia
//     de alternativa: esta org no tiene listings cargados.)

// --- 1. Que el surtido baje con sus datos, no solo la estructura ---
List<cgc_sync__Sync_Tracked_Object_Config__c> cfgs = [
  SELECT Id, cgc_sync__Object_Api_Name__c, cgc_sync__Only_Metadata_Needed__c
  FROM cgc_sync__Sync_Tracked_Object_Config__c
  WHERE cgc_sync__Object_Api_Name__c = 'Assortment'
];
for (cgc_sync__Sync_Tracked_Object_Config__c c : cfgs) {
  c.cgc_sync__Only_Metadata_Needed__c = false;
  c.cgc_sync__Active__c = true;
}
update cfgs;
System.debug('CONFIG_ASSORTMENT=' + cfgs.size());

// --- 2. Que las plantillas tomen los productos del surtido del documento ---
List<cgcloud__Order_Template__c> plantillas = [
  SELECT Id, Name, cgcloud__Sales_Document_Assortment__c
  FROM cgcloud__Order_Template__c WHERE Name LIKE 'Mako%'
];
for (cgcloud__Order_Template__c t : plantillas) {
  t.cgcloud__Sales_Document_Assortment__c = true;
  t.cgcloud__Sales_Document_Assortment_Filter__c = false;
}
update plantillas;
System.debug('PLANTILLAS=' + plantillas.size());

for (cgcloud__Order_Template__c t : [
  SELECT Name, cgcloud__Sales_Document_Assortment__c, cgcloud__Customer_Selling_Assortment__c,
         cgcloud__Listing_Finding__c
  FROM cgcloud__Order_Template__c WHERE Name LIKE 'Mako%'
]) {
  System.debug('OK ' + t.Name
    + ' surtidoDocumento=' + t.cgcloud__Sales_Document_Assortment__c
    + ' surtidoCliente=' + t.cgcloud__Customer_Selling_Assortment__c
    + ' listing=' + t.cgcloud__Listing_Finding__c);
}
