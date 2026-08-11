PermissionSet ps = new PermissionSet(
    Name = 'Bypass_MFA',
    Label = 'Bypass MFA',
    PermissionsWaiveMultiFactorAuthentication = true
);
insert ps;

User u = [SELECT Id FROM User WHERE Username = 'promotor@maco.com' LIMIT 1];

PermissionSetAssignment psa = new PermissionSetAssignment(
    AssigneeId = u.Id,
    PermissionSetId = ps.Id
);
insert psa;
