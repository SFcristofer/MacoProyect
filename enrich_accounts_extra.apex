List<Account> accsToUpdate = [SELECT Id, Name FROM Account WHERE Name LIKE '%Tienda%'];
for(Account acc : accsToUpdate) {
    acc.Type = 'Customer';
    acc.Industry = 'Retail';
}
update accsToUpdate;
System.debug('Accounts enriched with Type and Industry.');
