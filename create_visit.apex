Id storeId = '001WD00000tLzooYAC';
Id locationId = '131WD000002CQyTYAW';
User u = [SELECT Id FROM User WHERE Username = 'promotor@maco.com' LIMIT 1];

try {
    SObject v = (SObject)Type.forName('Visit').newInstance();
    v.put('AccountId', storeId);
    v.put('VisitorId', u.Id);
    v.put('PlaceId', locationId);
    v.put('PlannedVisitStartTime', Datetime.now());
    v.put('PlannedVisitEndTime', Datetime.now().addHours(2));
    v.put('Status', 'Planned');
    insert v;
    System.debug('Visit standard created!');
} catch(Exception e) {
    System.debug('Error creando Visit standard: ' + e.getMessage());
}
