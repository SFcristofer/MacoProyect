// Detecta campos de los fieldsets de movilidad que el promotor NO puede leer.
// Solo mira campos "permissionable": los que no lo son estan siempre visibles.
String USUARIO = 'promotor@maco.com';

Set<String> permitidos = new Set<String>();
for (FieldPermissions fp : [
  SELECT SobjectType, Field
  FROM FieldPermissions
  WHERE PermissionsRead = true
    AND ParentId IN (SELECT PermissionSetId FROM PermissionSetAssignment WHERE Assignee.Username = :USUARIO)
  LIMIT 50000
]) {
  permitidos.add(fp.Field.toLowerCase());
}

Map<String, Schema.SObjectType> gd = Schema.getGlobalDescribe();
List<String> objetos = new List<String>{
  'Account','Contact','Lead','User','Product2','Pricebook2','PricebookEntry',
  'Order','OrderItem','Task','Event','Case','Asset','Visit','RetailStore'
};
for (String n : gd.keySet()) {
  if (n.startsWith('cgcloud__')) { objetos.add(n); }
}

List<String> faltantes = new List<String>();
for (String obj : objetos) {
  Schema.SObjectType t = gd.get(obj.toLowerCase());
  if (t == null) { continue; }
  Schema.DescribeSObjectResult d = t.getDescribe();
  Map<String, Schema.FieldSet> fss = d.fieldSets.getMap();
  if (fss.isEmpty()) { continue; }
  Map<String, Schema.SObjectField> campos = d.fields.getMap();
  Set<String> yaVistos = new Set<String>();
  for (String fsName : fss.keySet()) {
    if (!fsName.contains('mobility')) { continue; }
    for (Schema.FieldSetMember m : fss.get(fsName).getFields()) {
      String path = m.getFieldPath();
      if (path.contains('.')) { continue; }
      Schema.SObjectField f = campos.get(path.toLowerCase());
      if (f == null) { continue; }
      Schema.DescribeFieldResult dfr = f.getDescribe();
      if (!dfr.isPermissionable()) { continue; }
      String clave = d.getName() + '.' + dfr.getName();
      if (yaVistos.contains(clave)) { continue; }
      yaVistos.add(clave);
      if (!permitidos.contains(clave.toLowerCase())) {
        faltantes.add(clave);
      }
    }
  }
}
System.debug('FLS_CONOCIDOS=' + permitidos.size() + ' FALTANTES=' + faltantes.size());
System.debug('LISTA:: ' + String.join(faltantes, ','));
