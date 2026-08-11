List<cgc_sync__Sync_Tracked_Object_Config__c> configs = [SELECT Id, cgc_sync__Object_Api_Name__c, cgc_sync__Fieldset_Name_List__c FROM cgc_sync__Sync_Tracked_Object_Config__c WHERE cgc_sync__Object_Api_Name__c IN ('Account', 'cgcloud__Account_Extension__c', 'RetailStore')];

for (cgc_sync__Sync_Tracked_Object_Config__c config : configs) {
    if (config.cgc_sync__Fieldset_Name_List__c == null || config.cgc_sync__Fieldset_Name_List__c == '') {
        config.cgc_sync__Fieldset_Name_List__c = 'cgcloud__MobilityRelevant';
    } else if (!config.cgc_sync__Fieldset_Name_List__c.contains('MobilityRelevant')) {
        config.cgc_sync__Fieldset_Name_List__c += ';cgcloud__MobilityRelevant';
    }
}
update configs;
System.debug('Updated Sync Tracked Object Configs to include MobilityRelevant fieldset.');
