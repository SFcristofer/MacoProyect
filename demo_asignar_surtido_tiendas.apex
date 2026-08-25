// Asigna el surtido a todas las tiendas y cuentas de la demo.
// La tienda que ya funcionaba tenia DOS registros: uno por RetailStore y otro por Account.
// Se replica ese patron. Las fechas deben caer dentro de la vigencia del surtido.
Assortment surtido = [
  SELECT Id, Name, cgcloud__Valid_From__c, cgcloud__Valid_Thru__c, cgcloud__Sales_Org__c
  FROM Assortment WHERE Name = 'Surtido Mako Centro Prueba' LIMIT 1
];
System.debug('SURTIDO ' + surtido.Name + ' salesOrg=' + surtido.cgcloud__Sales_Org__c
  + ' vigencia=' + surtido.cgcloud__Valid_From__c + ' a ' + surtido.cgcloud__Valid_Thru__c);

Set<Id> tiendasYa = new Set<Id>();
Set<Id> cuentasYa = new Set<Id>();
for (StoreAssortment sa : [SELECT RetailStoreId, AccountId FROM StoreAssortment WHERE AssortmentId = :surtido.Id]) {
  if (sa.RetailStoreId != null) { tiendasYa.add(sa.RetailStoreId); }
  if (sa.AccountId != null) { cuentasYa.add(sa.AccountId); }
}

List<StoreAssortment> nuevas = new List<StoreAssortment>();
List<String> etiquetas = new List<String>();
for (RetailStore rs : [SELECT Id, Name, AccountId, Account.Name, Account.cgcloud__Sales_Org__c FROM RetailStore]) {
  if (!cuentasYa.contains(rs.AccountId)) {
    nuevas.add(new StoreAssortment(
      AssortmentId = surtido.Id,
      AccountId = rs.AccountId,
      StartDate = surtido.cgcloud__Valid_From__c,
      EndDate = surtido.cgcloud__Valid_Thru__c
    ));
    etiquetas.add('CUENTA ' + rs.Account.Name + ' (salesOrg=' + rs.Account.cgcloud__Sales_Org__c + ')');
  }
  if (!tiendasYa.contains(rs.Id)) {
    nuevas.add(new StoreAssortment(
      AssortmentId = surtido.Id,
      RetailStoreId = rs.Id,
      StartDate = surtido.cgcloud__Valid_From__c,
      EndDate = surtido.cgcloud__Valid_Thru__c
    ));
    etiquetas.add('TIENDA ' + rs.Name);
  }
}

Database.SaveResult[] res = Database.insert(nuevas, false);
Integer ok = 0;
for (Integer i = 0; i < res.size(); i++) {
  if (res[i].isSuccess()) {
    ok++;
  } else {
    System.debug('FALLO ' + etiquetas[i] + ' -> ' + res[i].getErrors()[0].getMessage());
  }
}
System.debug('CREADAS=' + ok + ' DE ' + nuevas.size());
