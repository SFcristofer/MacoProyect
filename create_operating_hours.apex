// Create Operating Hours
OperatingHours oh = new OperatingHours();
oh.Name = 'Horario Normal Retail';
oh.TimeZone = 'America/Mexico_City';
insert oh;

// Create Time Slots for the Operating Hours (Monday-Friday 9am to 6pm)
List<TimeSlot> slots = new List<TimeSlot>();
List<String> days = new List<String>{'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday'};
for(String d : days) {
    TimeSlot ts = new TimeSlot();
    ts.OperatingHoursId = oh.Id;
    ts.DayOfWeek = d;
    ts.StartTime = Time.newInstance(9, 0, 0, 0);
    ts.EndTime = Time.newInstance(18, 0, 0, 0);
    slots.add(ts);
}
insert slots;

// Assign to Accounts and RetailStores
List<Account> accs = [SELECT Id FROM Account WHERE Name LIKE '%Tienda%' OR Name LIKE '%Matriz%'];
for(Account a : accs) {
    a.OperatingHoursId = oh.Id;
}
update accs;

List<RetailStore> stores = [SELECT Id FROM RetailStore WHERE AccountId IN :accs];
for(RetailStore rs : stores) {
    rs.OperatingHoursId = oh.Id;
    rs.PreferredVisitHoursId = oh.Id;
}
update stores;
System.debug('Operating Hours populated successfully!');
