List<Id> prodIds = new List<Id>{'01tVy00000ItnqYIAR', '01tVy00000ItnqZIAR', '01tVy00000ItnqaIAB', '01tVy00000ItnqbIAB', '01tVy00000ItnqcIAB'};
List<cgcloud__Unit_of_Measure__c> uoms = new List<cgcloud__Unit_of_Measure__c>();
for(Id pid : prodIds) {
    uoms.add(new cgcloud__Unit_of_Measure__c(
        cgcloud__Product__c = pid,
        cgcloud__Unit_Type__c = 'SalesUnit',
        cgcloud__Is_Order_Unit__c = true,
        cgcloud__Order_Ability__c = true,
        cgcloud__Sort__c = 1
    ));
}
try {
    insert uoms;
    System.debug('UOMs creados con éxito');
} catch(Exception e) {
    System.debug('Error: ' + e.getMessage());
}
