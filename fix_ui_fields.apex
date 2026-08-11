List<Account> accounts = [SELECT Id, Name, BillingStreet, BillingCity, BillingState, BillingPostalCode, Phone, cgcloud__Account_Email__c FROM Account WHERE Name LIKE '%Tienda%' OR Name LIKE '%Matriz%'];

// 1. Create or Update Contacts
List<Contact> contactsToUpsert = new List<Contact>();
for (Account acc : accounts) {
    Contact c = new Contact();
    c.AccountId = acc.Id;
    c.LastName = 'Manager ' + acc.Name;
    c.Phone = '+52 55 1234 5678';
    c.Email = 'contacto@' + acc.Name.replaceAll('\\s+','').toLowerCase() + '.com';
    c.Fax = '+52 55 9876 5432';
    contactsToUpsert.add(c);
}
insert contactsToUpsert;

// Map contacts to Account Id
Map<Id, Id> accToContactId = new Map<Id, Id>();
for(Contact c : contactsToUpsert) {
    accToContactId.put(c.AccountId, c.Id);
}

// 2. Create or Update Retail Stores
List<RetailStore> existingStores = [SELECT Id, AccountId FROM RetailStore WHERE AccountId IN :accounts];
Map<Id, RetailStore> accToStore = new Map<Id, RetailStore>();
for(RetailStore rs : existingStores) {
    accToStore.put(rs.AccountId, rs);
}

List<RetailStore> storesToUpsert = new List<RetailStore>();
for (Account acc : accounts) {
    RetailStore rs = accToStore.containsKey(acc.Id) ? accToStore.get(acc.Id) : new RetailStore();
    rs.AccountId = acc.Id;
    rs.Name = acc.Name;
    rs.Street = 'Av. Principal 123';
    rs.City = 'Ciudad de Mexico';
    rs.State = 'CDMX';
    rs.PostalCode = '12345';
    rs.PrimaryContactId = accToContactId.get(acc.Id);
    storesToUpsert.add(rs);
}
upsert storesToUpsert;

// 3. Update Account Extensions
List<cgcloud__Account_Extension__c> extensions = [SELECT Id, cgcloud__Account__c FROM cgcloud__Account_Extension__c WHERE cgcloud__Account__c IN :accounts];
for(cgcloud__Account_Extension__c ext : extensions) {
    ext.cgcloud__Match_Code__c = 'MATCH-001';
    ext.cgcloud__Class_Of_Trade__c = 'Hypermarket'; 
    ext.cgcloud__Company_Type__c = 'Store';
}
update extensions;

System.debug('Fixed all RetailStore, Contact, and Extension data for Mobile App UI!');
