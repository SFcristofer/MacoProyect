List<Account> accsToUpdate = [SELECT Id, Name FROM Account WHERE Name LIKE '%Tienda%'];
for(Account acc : accsToUpdate) {
    if(acc.Name.contains('Matriz')) {
        acc.BillingStreet = 'Av. Paseo de la Reforma 222';
        acc.BillingCity = 'Ciudad de México';
        acc.BillingState = 'CDMX';
        acc.BillingPostalCode = '06600';
        acc.BillingCountry = 'Mexico';
        acc.Phone = '+52 55 1234 5678';
        acc.Website = 'https://www.maco-matriz.com.mx';
        acc.Description = 'Sede corporativa central y almacén principal de la zona.';
        acc.NumberOfEmployees = 150;
        acc.AnnualRevenue = 5000000;
        acc.cgcloud__Account_Email__c = 'contacto@maco-matriz.com.mx';
        acc.cgcloud__Account_Number__c = 'ACC-001-MATRIZ';
        acc.cgcloud__Name_2__c = 'Maco Central';
    } else if(acc.Name.contains('Prueba 1')) {
        acc.BillingStreet = 'Insurgentes Sur 1000';
        acc.BillingCity = 'Ciudad de México';
        acc.BillingState = 'CDMX';
        acc.BillingPostalCode = '03100';
        acc.BillingCountry = 'Mexico';
        acc.Phone = '+52 55 2345 6789';
        acc.Website = 'https://www.tienda1.com.mx';
        acc.Description = 'Sucursal de alto volumen en el sur de la ciudad.';
        acc.NumberOfEmployees = 45;
        acc.AnnualRevenue = 1200000;
        acc.cgcloud__Account_Email__c = 'sucursal1@tienda.com.mx';
        acc.cgcloud__Account_Number__c = 'ACC-002-SUC1';
        acc.cgcloud__Name_2__c = 'Sucursal Insurgentes';
    } else if(acc.Name.contains('Prueba 2')) {
        acc.BillingStreet = 'Av. Chapultepec 500';
        acc.BillingCity = 'Guadalajara';
        acc.BillingState = 'Jalisco';
        acc.BillingPostalCode = '44100';
        acc.BillingCountry = 'Mexico';
        acc.Phone = '+52 33 3456 7890';
        acc.Website = 'https://www.tienda2.com.mx';
        acc.Description = 'Sucursal clave para distribución regional de occidente.';
        acc.NumberOfEmployees = 60;
        acc.AnnualRevenue = 2000000;
        acc.cgcloud__Account_Email__c = 'sucursal2@tienda.com.mx';
        acc.cgcloud__Account_Number__c = 'ACC-003-SUC2';
        acc.cgcloud__Name_2__c = 'Sucursal Chapultepec';
    } else if(acc.Name.contains('Prueba 3')) {
        acc.BillingStreet = 'Av. Constitución 100';
        acc.BillingCity = 'Monterrey';
        acc.BillingState = 'Nuevo León';
        acc.BillingPostalCode = '64000';
        acc.BillingCountry = 'Mexico';
        acc.Phone = '+52 81 4567 8901';
        acc.Website = 'https://www.tienda3.com.mx';
        acc.Description = 'Sucursal norte, mercado industrial y comercial.';
        acc.NumberOfEmployees = 30;
        acc.AnnualRevenue = 800000;
        acc.cgcloud__Account_Email__c = 'sucursal3@tienda.com.mx';
        acc.cgcloud__Account_Number__c = 'ACC-004-SUC3';
        acc.cgcloud__Name_2__c = 'Sucursal Monterrey';
    }
}
update accsToUpdate;
System.debug('Accounts enriched with realistic data.');
