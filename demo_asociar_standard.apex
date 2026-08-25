// Deja operativa la plantilla "Standard" del paquete como alternativa segura para la demo.
// En esta org las unicas asociaciones plantilla-partida eran las de Mako, por eso
// "Standard Order" fallaba con "no valid main item template found".
cgcloud__Order_Template__c std = [
  SELECT Id, Name, cgcloud__Creation_Platform__c
  FROM cgcloud__Order_Template__c
  WHERE Name = 'Standard' AND cgcloud__Mobility_Relevant__c = true
  LIMIT 1
];
cgcloud__Order_Item_Template__c partida = [
  SELECT Id, Name FROM cgcloud__Order_Item_Template__c
  WHERE Name = 'Standard' AND cgcloud__Sales_Org__c = '0001'
  LIMIT 1
];
System.debug('PLANTILLA=' + std.Name + ' [' + std.cgcloud__Creation_Platform__c + ']  PARTIDA=' + partida.Name);

List<cgcloud__Order_Item_Order_Template_Association__c> ya = [
  SELECT Id FROM cgcloud__Order_Item_Order_Template_Association__c
  WHERE cgcloud__Order_Template__c = :std.Id
];
if (ya.isEmpty()) {
  insert new cgcloud__Order_Item_Order_Template_Association__c(
    cgcloud__Order_Template__c = std.Id,
    cgcloud__Order_Item_Template__c = partida.Id,
    cgcloud__Main__c = true,
    cgcloud__Valid_From__c = Date.newInstance(2026, 1, 1),
    cgcloud__Valid_Thru__c = Date.newInstance(2099, 12, 31)
  );
  System.debug('ASOCIACION_CREADA');
} else {
  System.debug('YA_EXISTIA');
}

// Y que la partida Standard permita anadir productos a mano
partida.cgcloud__Add_Allowed__c = true;
partida.cgcloud__Modify_Quantity__c = 'Yes';
update partida;

for (cgcloud__Order_Item_Order_Template_Association__c a : [
  SELECT cgcloud__Order_Template__r.Name, cgcloud__Order_Item_Template__r.Name, cgcloud__Main__c
  FROM cgcloud__Order_Item_Order_Template_Association__c
]) {
  System.debug('ASOC ' + a.cgcloud__Order_Template__r.Name + ' -> '
    + a.cgcloud__Order_Item_Template__r.Name + ' main=' + a.cgcloud__Main__c);
}
