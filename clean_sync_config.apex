try {
    delete [SELECT Id FROM cgc_sync__Sync_Mobile_App_PL_Map__c WHERE cgc_sync__SObject_Name__c IN ('Account_Task__c', 'Account_Extension__c')];
    System.debug('Deleted bad PL maps');
} catch(Exception e) {
    System.debug(e.getMessage());
}
try {
    delete [SELECT Id FROM cgc_sync__Sync_Tracked_Object_Config__c WHERE cgc_sync__SObject_Name__c IN ('Account_Task__c', 'Account_Extension__c')];
    System.debug('Deleted bad tracked objects');
} catch(Exception e) {
    System.debug(e.getMessage());
}
