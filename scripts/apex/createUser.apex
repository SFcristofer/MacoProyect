Profile p = [SELECT Id FROM Profile WHERE Name = 'Standard User' LIMIT 1];
User u = new User(
    Alias = 'promako',
    Email = 'cristofer.contreras@technovalue.com.mx',
    EmailEncodingKey = 'UTF-8',
    LastName = 'Promotor',
    LanguageLocaleKey = 'es_MX',
    LocaleSidKey = 'es_MX',
    ProfileId = p.Id,
    TimeZoneSidKey = 'America/Mexico_City',
    Username = 'promotor.mako@maco.com.mx.dev2'
);
insert u;

PermissionSetLicense psl1 = [SELECT Id FROM PermissionSetLicense WHERE MasterLabel = 'Direct Store Delivery for Consumer Goods Offline Mobile App Psl' LIMIT 1];
PermissionSetLicense psl2 = [SELECT Id FROM PermissionSetLicense WHERE MasterLabel = 'Lightning Retail Execution Starter Psl' LIMIT 1];

insert new PermissionSetLicenseAssign(AssigneeId = u.Id, PermissionSetLicenseId = psl1.Id);
insert new PermissionSetLicenseAssign(AssigneeId = u.Id, PermissionSetLicenseId = psl2.Id);
