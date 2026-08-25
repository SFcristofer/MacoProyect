// Habilita la captura de pedidos en el movil.
// Tres piezas que estaban vacias y se bloquean entre si:
//   1. Order Template sin User Roles  -> la lista "Order Types" sale vacia (vacio = ningun rol)
//   2. Account Extension sin Orderer Type -> la cuenta no puede pedir
//   3. Account Extension sin Price Type   -> la condicion de precio nunca casa y el precio sale 0

// --- 1. Plantillas de pedido de MACO ---
List<cgcloud__Order_Template__c> plantillas = [
  SELECT Id, Name FROM cgcloud__Order_Template__c WHERE Name LIKE 'Mako%'
];
for (cgcloud__Order_Template__c t : plantillas) {
  t.cgcloud__User_Roles__c = 'CGCloud_Retail_Admin;CGCloud_Sales_User;CGCloud_Supervisor;'
                           + 'CGCloud_Route_Sales_User;CGCloud_Hybrid_User;CGCloud_Tour_User';
  t.cgcloud__Allowed_Orderer_Types__c = 'Direct;Indirect;Replenishment';
}
update plantillas;
System.debug('PLANTILLAS=' + plantillas.size());

// --- 2 y 3. Extensiones de cuenta ---
List<cgcloud__Account_Extension__c> exts = [
  SELECT Id, cgcloud__Account__r.Name, cgcloud__Order_Role_Orderer_Type__c,
         cgcloud__Customer_Role_Price_Type__c
  FROM cgcloud__Account_Extension__c
];
for (cgcloud__Account_Extension__c e : exts) {
  e.cgcloud__Order_Role_Orderer_Type__c = 'Direct';
  e.cgcloud__Order_Role_Order_Template_Blocked__c = '0';
  e.cgcloud__Order_Role_Valid_From__c = Date.newInstance(2026, 1, 1);
  e.cgcloud__Order_Role_Valid_Thru__c = Date.newInstance(2099, 12, 31);
  // El tipo de precio de la cuenta tiene que coincidir con el de la condicion.
  e.cgcloud__Customer_Role_Price_Type__c = 'factory';
  e.cgcloud__Customer_Role_Price_List_type__c = 'NotRelevant';
}
update exts;
System.debug('EXTENSIONES=' + exts.size());

// --- Las condiciones se alinean con la cuenta: sin filtro por lista de precios ---
List<cgcloud__Product_Condition__c> cond = [
  SELECT Id FROM cgcloud__Product_Condition__c
];
for (cgcloud__Product_Condition__c c : cond) {
  c.cgcloud__Price_Type__c = 'factory';
  c.cgcloud__Price_List_Type__c = 'NotRelevant';
}
update cond;
System.debug('CONDICIONES=' + cond.size());
