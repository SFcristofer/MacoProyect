List<User> users = [SELECT Id, Name, cgcloud__Sales_Org__c, cgcloud__Mobility_Sales_Org__c FROM User WHERE Username = 'promotor@maco.com' LIMIT 1];
if(!users.isEmpty()) {
    User u = users[0];
    System.debug('Sales Org: ' + u.cgcloud__Sales_Org__c + ', Mobility Sales Org: ' + u.cgcloud__Mobility_Sales_Org__c);
    
    // Si no es 0001, actualizarlo
    if(u.cgcloud__Sales_Org__c != '0001' || u.cgcloud__Mobility_Sales_Org__c != '0001') {
        u.cgcloud__Sales_Org__c = '0001';
        u.cgcloud__Mobility_Sales_Org__c = '0001';
        update u;
        System.debug('Sales Org actualizado a 0001.');
    }
}
