User u = [SELECT ProfileId FROM User WHERE Username = 'promotor@maco.com' LIMIT 1];
List<PermissionSetAssignment> psas = [SELECT PermissionSetId, PermissionSet.Name FROM PermissionSetAssignment WHERE AssigneeId = :u.Id];
System.debug('Profile: ' + u.ProfileId);
for(PermissionSetAssignment psa : psas) {
    System.debug('Permission Set: ' + psa.PermissionSet.Name);
}
