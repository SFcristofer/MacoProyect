cgcloud__Order_Template__c std = [SELECT cgcloud__Order_Items_Json__c, cgcloud__Order_Page_Header_Json__c FROM cgcloud__Order_Template__c WHERE Name = 'Standard Cash Order' LIMIT 1];

List<cgcloud__Order_Template__c> makoTemplates = [SELECT Id FROM cgcloud__Order_Template__c WHERE Name IN ('Mako Pedido', 'Mako Cotización')];
for(cgcloud__Order_Template__c t : makoTemplates) {
    t.cgcloud__Order_Items_Json__c = std.cgcloud__Order_Items_Json__c;
    t.cgcloud__Order_Page_Header_Json__c = std.cgcloud__Order_Page_Header_Json__c;
}
update makoTemplates;

System.debug('JSON copiado a las plantillas de Mako');
