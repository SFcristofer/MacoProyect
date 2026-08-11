Account acc = new Account(Name='Mako Tienda Matriz', RFC__c='XAXX010101000');
insert acc;

Schema.Location loc = new Schema.Location(Name='Ubicacion Mako', LocationType='Store');
insert loc;

RetailStore store = new RetailStore(
    Name='Tienda Mako Centro', 
    AccountId=acc.Id, 
    LocationId=loc.Id
);
insert store;

User promotor = [SELECT Id FROM User WHERE Username = 'promotor@maco.com' LIMIT 1];

Visit v = new Visit(
    AccountId = acc.Id,
    PlaceId = loc.Id,
    VisitorId = promotor.Id,
    PlannedVisitStartTime = System.now().addHours(-1),
    PlannedVisitEndTime = System.now().addHours(2),
    Status = 'Planned'
);
insert v;

System.debug('Visita Creada Exitosamente: ' + v.Id);
