List<cgc_sync__Sync_Mobile_App_Log__c> messages = [SELECT Id, cgc_sync__Log_Level__c, cgc_sync__Message__c, cgc_sync__Details__c, cgc_sync__Generated_At__c, cgc_sync__SubmittedBy__r.Name FROM cgc_sync__Sync_Mobile_App_Log__c ORDER BY cgc_sync__Generated_At__c DESC LIMIT 5];
if(messages.isEmpty()) {
    System.debug('No hay errores en cgc_sync__Sync_Mobile_App_Log__c.');
} else {
    for(cgc_sync__Sync_Mobile_App_Log__c m : messages) {
        System.debug(m.cgc_sync__Generated_At__c + ' - ' + m.cgc_sync__SubmittedBy__r.Name + ' [' + m.cgc_sync__Log_Level__c + ']: ' + m.cgc_sync__Message__c);
    }
}
