// La org no tenia NINGUNA numeracion de documentos configurada:
//   cgcloud__System_Number__c, _Segment__c y _Last__c estaban los tres a cero.
// Sin numeracion la app no puede asignar numero al pedido, se queda en Initial
// y nunca abre la pantalla de partidas. En el log:
//   00000275 SysNumber - System_Number_Last__c table not having Id
//
// La validacion del paquete exige que una numeracion activa tenga al menos tres
// segmentos: LU (identificador del dispositivo), InitCounter y Counter, sin repetir tipos.

String SALES_ORG = '0001';

// Se crea inactiva: no se puede activar hasta que tenga los tres segmentos
cgcloud__System_Number__c numeracion = new cgcloud__System_Number__c(
  cgcloud__Active__c = false,
  cgcloud__Sales_Org__c = SALES_ORG,
  cgcloud__Usage__c = 'OrderEntry',
  cgcloud__Warning_Limit__c = 900000
);
insert numeracion;
System.debug('NUMERACION=' + numeracion.Id);

List<cgcloud__System_Number_Segment__c> segmentos = new List<cgcloud__System_Number_Segment__c>{
  // Identificador del dispositivo: evita que dos tablets generen el mismo numero
  new cgcloud__System_Number_Segment__c(
    cgcloud__System_Number__c = numeracion.Id,
    cgcloud__Segment_Type__c = 'LU',
    cgcloud__Segment_Length__c = 4,
    cgcloud__Numerical_System__c = 'Decimal',
    cgcloud__Sort__c = 1
  ),
  // Contador de arranque
  new cgcloud__System_Number_Segment__c(
    cgcloud__System_Number__c = numeracion.Id,
    cgcloud__Segment_Type__c = 'InitCounter',
    cgcloud__Segment_Length__c = 2,
    cgcloud__Numerical_System__c = 'Decimal',
    cgcloud__Initial_Value__c = '1',
    cgcloud__Max_Value__c = '99',
    cgcloud__Sort__c = 2
  ),
  // Contador del documento
  new cgcloud__System_Number_Segment__c(
    cgcloud__System_Number__c = numeracion.Id,
    cgcloud__Segment_Type__c = 'Counter',
    cgcloud__Segment_Length__c = 6,
    cgcloud__Numerical_System__c = 'Decimal',
    cgcloud__Initial_Value__c = '1',
    cgcloud__Max_Value__c = '999999',
    cgcloud__Sort__c = 3
  )
};
insert segmentos;
System.debug('SEGMENTOS=' + segmentos.size());

// Ya con los tres segmentos, se activa
numeracion.cgcloud__Active__c = true;
update numeracion;
System.debug('ACTIVADA');

// El contador actual: el registro que el log decia que faltaba
insert new cgcloud__System_Number_Last__c(
  cgcloud__System_Number__c = numeracion.Id,
  cgcloud__Last__c = '0'
);
System.debug('CONTADOR_CREADO');

// Se engancha a las plantillas de pedido de movil
List<cgcloud__Order_Template__c> plantillas = [
  SELECT Id, Name FROM cgcloud__Order_Template__c
  WHERE cgcloud__Sales_Org__c = :SALES_ORG AND cgcloud__Mobility_Relevant__c = true
];
for (cgcloud__Order_Template__c t : plantillas) {
  t.cgcloud__System_Number__c = numeracion.Id;
  t.cgcloud__Id_Generation__c = 'Creation';
}
update plantillas;
System.debug('PLANTILLAS_CON_NUMERACION=' + plantillas.size());
for (cgcloud__Order_Template__c t : plantillas) { System.debug('  -> ' + t.Name); }
