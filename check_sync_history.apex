List<cgc_sync__Sync_History__c> history = [SELECT Id, Name, cgc_sync__Sync_Status__c, cgc_sync__Sync_Start_Time__c, cgc_sync__Sync_End_Time__c, cgc_sync__User__r.Name, cgc_sync__Error_Message__c FROM cgc_sync__Sync_History__c ORDER BY cgc_sync__Sync_Start_Time__c DESC LIMIT 5];
for(cgc_sync__Sync_History__c h : history) {
    System.debug(h.cgc_sync__Sync_Start_Time__c + ' - ' + h.cgc_sync__User__r.Name + ' [' + h.cgc_sync__Sync_Status__c + ']: ' + h.cgc_sync__Error_Message__c);
}
