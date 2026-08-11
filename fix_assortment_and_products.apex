// 1. Encontrar la plantilla de Surtido dinámicamente y arreglarla
Assortment assortment = [SELECT Id, cgcloud__Product_Assortment_Template__c FROM Assortment WHERE Id = '0aOWD0000000Bpt2AE' LIMIT 1];
Id patId = assortment.cgcloud__Product_Assortment_Template__c;

if(patId != null) {
    cgcloud__Product_Assortment_Template__c pat = [SELECT Id, cgcloud__Account_Multiplicity__c FROM cgcloud__Product_Assortment_Template__c WHERE Id = :patId LIMIT 1];
    if(pat.cgcloud__Account_Multiplicity__c != 'Multiple') {
        pat.cgcloud__Account_Multiplicity__c = 'Multiple';
        update pat;
        System.debug('Multiplicity updated to Multiple on template ' + patId);
    }
}

// 2. Insert StoreAssortment
Id storeId = '001WD00000tLzooYAC';
Id assortmentId = '0aOWD0000000Bpt2AE';

List<StoreAssortment> sas = [SELECT Id FROM StoreAssortment WHERE AccountId = :storeId AND AssortmentId = :assortmentId];
if(sas.isEmpty()) {
    StoreAssortment sa = new StoreAssortment(
        AccountId = storeId,
        AssortmentId = assortmentId,
        StartDate = Date.newInstance(2026, 7, 28),
        EndDate = Date.newInstance(2099, 12, 31)
    );
    insert sa;
    System.debug('Surtido asignado a la tienda correctamente.');
} else {
    System.debug('El surtido ya estaba asignado.');
}

// 3. Corregir los 2 productos que faltaban
Id prodTemplateId = 'a4mWD000000UP7SYAW';
List<Product2> productsToFix = [SELECT Id, Name FROM Product2 WHERE Id IN ('01tVy00000ItnqbIAB', '01tVy00000ItnqcIAB')];
for(Product2 p : productsToFix) {
    p.cgcloud__State__c = '4';
    p.cgcloud__Product_Level__c = 'Product';
    p.cgcloud__Product_Template__c = prodTemplateId;
    p.cgcloud__Description_1_Language_1__c = p.Name;
}
if(!productsToFix.isEmpty()) {
    update productsToFix;
    System.debug('Productos faltantes corregidos.');
}
