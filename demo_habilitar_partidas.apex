// "Sorry, no valid main item template found!"
// La plantilla de pedido necesita UNA plantilla de partida marcada como principal.
// En MACO las asociaciones existian pero con Main = false, y las plantillas de partida
// estaban sin plataforma ni direccion de movimiento.

// --- La partida principal de cada plantilla Mako ---
List<cgcloud__Order_Item_Order_Template_Association__c> asocs = [
  SELECT Id, cgcloud__Order_Template__r.Name, cgcloud__Order_Item_Template__r.Name, cgcloud__Main__c
  FROM cgcloud__Order_Item_Order_Template_Association__c
];
for (cgcloud__Order_Item_Order_Template_Association__c a : asocs) {
  a.cgcloud__Main__c = true;
  a.cgcloud__Valid_From__c = Date.newInstance(2026, 1, 1);
  a.cgcloud__Valid_Thru__c = Date.newInstance(2099, 12, 31);
}
update asocs;
System.debug('ASOCIACIONES=' + asocs.size());

// --- Las plantillas de partida de MACO, alineadas con la "Standard" del paquete ---
List<cgcloud__Order_Item_Template__c> partidas = [
  SELECT Id, Name FROM cgcloud__Order_Item_Template__c WHERE Name LIKE 'Partida%'
];
for (cgcloud__Order_Item_Template__c p : partidas) {
  p.cgcloud__Active__c = true;
  p.cgcloud__Creation_Platform__c = 'Both';   // estaba vacio: no valia para movil
  p.cgcloud__Movement_Direction__c = 'Out';   // venta: sale mercancia
  p.cgcloud__Position__c = '1';
  p.cgcloud__Assortment_Relation__c = true;   // toma los productos del surtido
  p.cgcloud__Add_Allowed__c = true;           // el promotor puede anadir lineas
  p.cgcloud__Modify_Quantity__c = 'Yes';
}
update partidas;
System.debug('PARTIDAS=' + partidas.size());

for (cgcloud__Order_Item_Order_Template_Association__c a : [
  SELECT cgcloud__Order_Template__r.Name, cgcloud__Order_Item_Template__r.Name, cgcloud__Main__c
  FROM cgcloud__Order_Item_Order_Template_Association__c
]) {
  System.debug('OK ' + a.cgcloud__Order_Template__r.Name + ' -> '
    + a.cgcloud__Order_Item_Template__r.Name + ' main=' + a.cgcloud__Main__c);
}
