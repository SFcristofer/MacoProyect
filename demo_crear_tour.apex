// Crea la jornada (Tour) del promotor y le engancha las visitas del dia.
// La agenda "Planned Visits" de la app NO lee visitas sueltas: lee visitas de un Tour.
//   ValidToursForUser  -> Tour con Sales Org = la del usuario, Default_Driver = el usuario,
//                         Start <= NEXT_N_DAYS:1 y End >= LAST_N_DAYS:1
//   CallsOfToursForUser-> visitas de esos Tours que ademas tengan Visit Template
// OJO: la ventana es de un dia. Solo baja la jornada de ayer, hoy y manana.

String USUARIO = 'promotor@maco.com';
String SALES_ORG = '0001';
// Dias a preparar, en horario de Ciudad de Mexico (UTC-6)
List<Date> dias = new List<Date>{
  Date.newInstance(2026, 8, 17),
  Date.newInstance(2026, 8, 18)
};

User promotor = [SELECT Id FROM User WHERE Username = :USUARIO LIMIT 1];
Id rtEditable = Schema.SObjectType.cgcloud__Tour__c.getRecordTypeInfosByName()
                  .get('Tour Editable').getRecordTypeId();

List<cgcloud__Tour__c> tours = new List<cgcloud__Tour__c>();
for (Date d : dias) {
  // 07:00 a 19:00 hora local = 13:00 a 01:00 UTC
  tours.add(new cgcloud__Tour__c(
    RecordTypeId = rtEditable,
    Name = 'Jornada ' + d.format(),
    cgcloud__Default_Driver__c = promotor.Id,
    cgcloud__Sales_Org__c = SALES_ORG,
    cgcloud__Status__c = 'Open',
    cgcloud__Start_Date_Time__c = Datetime.newInstance(d, Time.newInstance(13, 0, 0, 0)),
    cgcloud__End_Date_Time__c = Datetime.newInstance(d.addDays(1), Time.newInstance(1, 0, 0, 0)),
    cgcloud__Description_Language_1__c = 'Ruta del promotor'
  ));
}
insert tours;
System.debug('TOURS_CREADOS=' + tours.size());

// Enganchar las visitas de cada dia a su jornada
Integer enganchadas = 0;
List<Visit> aActualizar = new List<Visit>();
for (Integer i = 0; i < dias.size(); i++) {
  Datetime desde = Datetime.newInstance(dias[i], Time.newInstance(6, 0, 0, 0));
  Datetime hasta = Datetime.newInstance(dias[i].addDays(1), Time.newInstance(6, 0, 0, 0));
  for (Visit v : [
    SELECT Id FROM Visit
    WHERE PlannedVisitStartTime >= :desde AND PlannedVisitStartTime < :hasta
  ]) {
    aActualizar.add(new Visit(Id = v.Id, cgcloud__Tour__c = tours[i].Id));
    enganchadas++;
  }
}
update aActualizar;
System.debug('VISITAS_ENGANCHADAS=' + enganchadas);

for (cgcloud__Tour__c t : [
  SELECT Id, Name, cgcloud__Status__c, cgcloud__Start_Date_Time__c FROM cgcloud__Tour__c
]) {
  Integer n = [SELECT COUNT() FROM Visit WHERE cgcloud__Tour__c = :t.Id];
  System.debug('TOUR ' + t.Name + ' inicio=' + t.cgcloud__Start_Date_Time__c + ' visitas=' + n);
}
