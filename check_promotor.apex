List<User> users = [SELECT Id, Name, Username FROM User WHERE Name LIKE '%Promotor%' OR Username LIKE '%promotor%' LIMIT 1];
if(!users.isEmpty()) {
    User u = users[0];
    System.debug('Usuario Promotor: ' + u.Name + ' (' + u.Username + ')');
    
    // Check Account Managers (Visibility over the store)
    List<cgcloud__Account_Manager__c> ams = [SELECT Id, cgcloud__Account__r.Name, cgcloud__Valid_From__c, cgcloud__Valid_Thru__c FROM cgcloud__Account_Manager__c WHERE cgcloud__User__c = :u.Id AND cgcloud__Account__r.Name LIKE '%Mako%'];
    if(!ams.isEmpty()) {
        System.debug('Tiendas asignadas (Account Managers):');
        for(cgcloud__Account_Manager__c am : ams) {
            System.debug('- ' + am.cgcloud__Account__r.Name + ' (Desde ' + am.cgcloud__Valid_From__c + ' hasta ' + am.cgcloud__Valid_Thru__c + ')');
        }
    } else {
        System.debug('⚠️ EL USUARIO NO TIENE TIENDAS ASIGNADAS.');
    }
} else {
    System.debug('No se encontró al usuario promotor.');
}
