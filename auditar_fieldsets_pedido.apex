// Revisa los fieldsets con los que la app dibuja las pantallas de pedido.
for (String obj : new List<String>{ 'cgcloud__Order__c', 'cgcloud__Order_Item__c', 'Assortment', 'AssortmentProduct', 'Product2' }) {
  Schema.SObjectType t = Schema.getGlobalDescribe().get(obj.toLowerCase());
  if (t == null) { System.debug('NO EXISTE ' + obj); continue; }
  Map<String, Schema.FieldSet> fss = t.getDescribe().fieldSets.getMap();
  System.debug('=== ' + obj + ' | fieldsets=' + fss.keySet());
  for (String k : fss.keySet()) {
    if (k.contains('mobility')) {
      System.debug('   ' + k + ' -> ' + fss.get(k).getFields().size() + ' campos');
    }
  }
}

// La configuracion de sincronizacion de los objetos de pedido, en detalle
for (cgc_sync__Sync_Tracked_Object_Config__c c : [
  SELECT cgc_sync__Object_Api_Name__c, cgc_sync__Fieldset_Name_List__c,
         cgc_sync__List_Header_Fieldset__c, cgc_sync__Layout_Needed__c,
         cgc_sync__Displayable__c, cgc_sync__Only_Metadata_Needed__c,
         cgc_sync__Where__c, cgc_sync__Order_By__c
  FROM cgc_sync__Sync_Tracked_Object_Config__c
  WHERE cgc_sync__Object_Api_Name__c IN ('cgcloud__Order__c','cgcloud__Order_Item__c','Assortment','AssortmentProduct')
]) {
  System.debug('CFG ' + c.cgc_sync__Object_Api_Name__c
    + ' | fieldsets=' + c.cgc_sync__Fieldset_Name_List__c
    + ' | header=' + c.cgc_sync__List_Header_Fieldset__c
    + ' | layout=' + c.cgc_sync__Layout_Needed__c
    + ' | soloMetadata=' + c.cgc_sync__Only_Metadata_Needed__c
    + ' | where=' + c.cgc_sync__Where__c);
}
