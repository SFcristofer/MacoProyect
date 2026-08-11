List<Product2> prods = [SELECT Id, Name, cgcloud__Description_1_Language_1__c FROM Product2 WHERE Id IN ('01tVy00000ItnqYIAR', '01tVy00000ItnqZIAR', '01tVy00000ItnqaIAB')];
for(Product2 p : prods) {
    p.cgcloud__Description_1_Language_1__c = p.Name;
}
update prods;
System.debug('Descripciones actualizadas.');
