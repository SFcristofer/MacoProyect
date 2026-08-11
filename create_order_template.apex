cgcloud__Order_Template__c template = new cgcloud__Order_Template__c(
    Name = 'Mako Pedido',
    cgcloud__Active__c = true
);
try {
    insert template;
    System.debug('Exito_Insert_Template_Id: ' + template.Id);
} catch(Exception e) {
    System.debug('Error_Insert_Template: ' + e.getMessage());
}
