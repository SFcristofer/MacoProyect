List<cgc_sync__Sync_Mobile_App_PL_Map__c> mappings = new List<cgc_sync__Sync_Mobile_App_PL_Map__c>();
mappings.add(new cgc_sync__Sync_Mobile_App_PL_Map__c(
    cgc_sync__Object__c = 'Account_Extension__c',
    cgc_sync__Field__c = 'Priority__c'
));
mappings.add(new cgc_sync__Sync_Mobile_App_PL_Map__c(
    cgc_sync__Object__c = 'Account_Task__c',
    cgc_sync__Field__c = 'Phase__c'
));
insert mappings;
System.debug('Inserted missing mappings');
