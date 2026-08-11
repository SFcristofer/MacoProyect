System.debug('=== LOGS MOVILES (cgc_sync__Sync_Mobile_App_Log__c) ===');
List<cgc_sync__Sync_Mobile_App_Log__c> mobileLogs = [SELECT Id, cgc_sync__Log_Level__c, cgc_sync__Message__c, cgc_sync__Generated_At__c FROM cgc_sync__Sync_Mobile_App_Log__c ORDER BY cgc_sync__Generated_At__c DESC LIMIT 5];
for(cgc_sync__Sync_Mobile_App_Log__c m : mobileLogs) {
    System.debug(m.cgc_sync__Generated_At__c + ' [' + m.cgc_sync__Log_Level__c + ']: ' + m.cgc_sync__Message__c);
}
