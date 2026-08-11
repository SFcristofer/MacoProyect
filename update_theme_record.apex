cgc_sync__Sync_Mobile_App_Theme__c theme = [SELECT Id, cgc_sync__Attachment_Id__c, cgc_sync__Attachment_Name__c FROM cgc_sync__Sync_Mobile_App_Theme__c WHERE Id = 'a2OWD00000DPo292AD'];
theme.cgc_sync__Attachment_Id__c = '068WD00000D5H0jYAF';
theme.cgc_sync__Attachment_Name__c = 'Salesforce_Theme_Icons_Maco.zip';
update theme;
System.debug('Theme updated!');
