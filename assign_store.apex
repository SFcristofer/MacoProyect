Id accId = '001WD00000tLzooYAC';
User u = [SELECT Id FROM User WHERE Username = 'promotor@maco.com' LIMIT 1];
List<cgcloud__Account_Manager__c> existing = [SELECT Id FROM cgcloud__Account_Manager__c WHERE cgcloud__User__c = :u.Id AND cgcloud__Account__c = :accId];
if(existing.isEmpty()) {
    cgcloud__Account_Manager__c am = new cgcloud__Account_Manager__c(
        cgcloud__Account__c = accId,
        cgcloud__User__c = u.Id,
        cgcloud__Management_Type__c = 'Sales',
        cgcloud__Valid_From__c = Date.today().addDays(-1),
        cgcloud__Valid_Thru__c = Date.newInstance(2099, 12, 31)
    );
    insert am;
    System.debug('Tienda asignada exitosamente al promotor.');
} else {
    System.debug('La tienda ya estaba asignada.');
}
