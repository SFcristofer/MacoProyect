String pkgName = 'SMADP-000005';
String query = 'SELECT Id, Name, (SELECT Id FROM AttachedContentDocuments) FROM cgc_sync__Sync_Mobile_App_Depl_Pkg__c WHERE Name = :pkgName LIMIT 1';
List<SObject> pkgs = Database.query(query);
if (pkgs.size() > 0) {
    SObject pkg = pkgs[0];
    System.debug('Package: ' + JSON.serialize(pkg));
    
    // Check assignments
    String assignQuery = 'SELECT Id FROM cgc_sync__Sync_Mobile_App_Depl_Pkg_As__c WHERE cgc_sync__Deployment_Package__c = \'' + pkg.Id + '\'';
    List<SObject> assigns = Database.query(assignQuery);
    System.debug('Assignments: ' + JSON.serialize(assigns));
} else {
    System.debug('Package not found.');
}
