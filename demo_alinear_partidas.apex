// La plantilla de partida de MACO estaba a medio configurar y por eso el pedido
// no dejaba anadir productos. Se alinea con la partida "Standard" del paquete.
//   Default_Logistic_Unit / Logistic_Category vacios -> no se puede crear una linea
//   Calculation_Group vacio -> la linea no entra en el calculo de precio
//   Description / Short_Text vacios -> no hay texto que dibujar
Map<String, String> textos = new Map<String, String>{
  'Partida Pedido' => 'Partida Pedido',
  'Partida Cotización' => 'Partida Cotización'
};
Map<String, String> cortos = new Map<String, String>{
  'Partida Pedido' => 'Ped',
  'Partida Cotización' => 'Cot'
};

List<cgcloud__Order_Item_Template__c> partidas = [
  SELECT Id, Name FROM cgcloud__Order_Item_Template__c WHERE Name LIKE 'Partida%'
];
for (cgcloud__Order_Item_Template__c p : partidas) {
  p.cgcloud__Default_Logistic_Unit__c = 'Order';
  p.cgcloud__Logistic_Category__c = 'Order';
  p.cgcloud__Calculation_Group__c = 'A';
  p.cgcloud__Complex_Pricing_Relevant__c = true;
  p.cgcloud__Policy__c = 'No';
  p.cgcloud__Quantity_Suggestion_Policy__c = 'OrderedQuantity';
  p.cgcloud__Modification_Reason__c = 'Opt';
  p.cgcloud__Description_Language_1__c = textos.get(p.Name);
  p.cgcloud__Description_Language_2__c = textos.get(p.Name);
  p.cgcloud__Short_Text__c = cortos.get(p.Name);
}
update partidas;
System.debug('PARTIDAS_ALINEADAS=' + partidas.size());

for (cgcloud__Order_Item_Template__c p : [
  SELECT Name, cgcloud__Default_Logistic_Unit__c, cgcloud__Logistic_Category__c,
         cgcloud__Calculation_Group__c, cgcloud__Add_Allowed__c, cgcloud__Assortment_Relation__c,
         cgcloud__Creation_Platform__c, cgcloud__Movement_Direction__c
  FROM cgcloud__Order_Item_Template__c WHERE Name LIKE 'Partida%'
]) {
  System.debug('OK ' + p.Name + ' unidad=' + p.cgcloud__Default_Logistic_Unit__c
    + ' categoria=' + p.cgcloud__Logistic_Category__c
    + ' grupoCalc=' + p.cgcloud__Calculation_Group__c
    + ' anadir=' + p.cgcloud__Add_Allowed__c
    + ' surtido=' + p.cgcloud__Assortment_Relation__c
    + ' plataforma=' + p.cgcloud__Creation_Platform__c);
}
