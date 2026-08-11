Id userId = '005WD00000XLPYpYAP';
Id accTemplateId = 'a2nWD000000dji4YAA';
Id visitTemplateId = 'a69WD00000CwG0gYAF';
Id salesOrgLookupId = 'a5HWD000000oPjC2AU'; 
Id locationId = '131WD000002CQyTYAW';

List<Account> newAccounts = new List<Account>();
for(Integer i=1; i<=3; i++) {
    Account a = new Account();
    a.Name = 'Super Tienda Prueba ' + i;
    a.cgcloud__Account_Template__c = accTemplateId;
    a.BillingStreet = 'Calle Falsa 12' + i;
    a.BillingCity = 'CDMX';
    a.BillingCountry = 'Mexico';
    a.BillingLatitude = 19.4326 + (i * 0.01);
    a.BillingLongitude = -99.1332 + (i * 0.01);
    a.ShippingStreet = 'Calle Falsa 12' + i;
    a.ShippingCity = 'CDMX';
    a.ShippingCountry = 'Mexico';
    a.ShippingLatitude = 19.4326 + (i * 0.01);
    a.ShippingLongitude = -99.1332 + (i * 0.01);
    newAccounts.add(a);
}
insert newAccounts;


List<cgcloud__Account_Extension__c> exts = new List<cgcloud__Account_Extension__c>();
List<cgcloud__Account_Manager__c> mgrs = new List<cgcloud__Account_Manager__c>();
List<AccountTeamMember> teams = new List<AccountTeamMember>();
List<Visit> visits = new List<Visit>();

for(Account a : newAccounts) {
    cgcloud__Account_Extension__c ext = new cgcloud__Account_Extension__c();
    ext.cgcloud__Account__c = a.Id;
    ext.cgcloud__Sales_Organization__c = salesOrgLookupId;
    ext.cgcloud__State__c = '010'; 
    ext.cgcloud__Phase__c = '3'; 
    
    ext.cgcloud__Store_Role_Valid_From__c = Date.today().addDays(-10);
    ext.cgcloud__Store_Role_Valid_Thru__c = Date.newInstance(2099, 12, 31);
    ext.cgcloud__Order_Role_Valid_From__c = Date.today().addDays(-10);
    ext.cgcloud__Order_Role_Valid_Thru__c = Date.newInstance(2099, 12, 31);
    ext.cgcloud__Delivery_Role_Valid_From__c = Date.today().addDays(-10);
    ext.cgcloud__Delivery_Role_Valid_Thru__c = Date.newInstance(2099, 12, 31);
    ext.cgcloud__Payer_Role_Valid_From__c = Date.today().addDays(-10);
    ext.cgcloud__Payer_Role_Valid_Thru__c = Date.newInstance(2099, 12, 31);
    exts.add(ext);
    
    cgcloud__Account_Manager__c am = new cgcloud__Account_Manager__c();
    am.cgcloud__Account__c = a.Id;
    am.cgcloud__User__c = userId;
    am.cgcloud__Management_Type__c = 'Sales';
    am.cgcloud__Valid_From__c = Date.today().addDays(-1);
    am.cgcloud__Valid_Thru__c = Date.newInstance(2099, 12, 31);
    mgrs.add(am);
    
    AccountTeamMember atm = new AccountTeamMember(
        AccountId = a.Id,
        UserId = userId,
        TeamMemberRole = 'Account Manager',
        AccountAccessLevel = 'Edit'
    );
    teams.add(atm);
    
    Visit v = new Visit();
    v.AccountId = a.Id;
    v.VisitorId = userId;
    v.PlaceId = locationId;
    v.cgcloud__Visit_Template__c = visitTemplateId;
    v.PlannedVisitStartTime = Datetime.now().addHours(-1);
    v.PlannedVisitEndTime = Datetime.now().addHours(1);
    v.Status = 'Planned';
    visits.add(v);
}

insert exts;
insert mgrs;
insert teams;
insert visits;

System.debug('Created 3 perfect customers');
