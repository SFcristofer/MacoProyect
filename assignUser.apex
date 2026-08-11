Id userId = [SELECT Id FROM User WHERE Username = 'promotor@maco.com.cpg' LIMIT 1].Id;
Id pkgId = 'a2FWD000002sAHO2A2';
cgc_sync__Sync_Mobile_App_Depl_Pkg_As__c rec = new cgc_sync__Sync_Mobile_App_Depl_Pkg_As__c(cgc_sync__User__c = userId, cgc_sync__Deployment_Package__c = pkgId);
try {
    insert rec;
    System.debug('SUCCESS_ASSIGNMENT');
} catch (Exception e) {
    System.debug('ERROR_ASSIGNMENT: ' + e.getMessage());
}
