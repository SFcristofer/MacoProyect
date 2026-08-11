List<cgcloud__Order_Template__c> ts = [SELECT Id, Name FROM cgcloud__Order_Template__c WHERE Name IN ('Mako Pedido', 'Mako Cotización')];
for(cgcloud__Order_Template__c t : ts) {
    t.cgcloud__Document_Transaction_Type__c = 'Order';
    t.cgcloud__Valid_From__c = Date.newInstance(2000, 1, 1);
}
update ts;
System.debug('Templates actualizados con éxito.');
