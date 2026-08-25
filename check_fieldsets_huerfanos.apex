// Busca campos referenciados en fieldsets que YA NO existen en el objeto.
// Acumula en una sola cadena: el log de execute anonymous se trunca con muchos debug.
Map<String, Schema.SObjectType> gd = Schema.getGlobalDescribe();
List<String> objetos = new List<String>{
  'Account','Contact','Lead','User','Product2','Pricebook2','PricebookEntry',
  'Order','OrderItem','Task','Event','Case','Asset','Visit','RetailStore'
};
for (String n : gd.keySet()) {
  if (n.startsWith('cgcloud__')) { objetos.add(n); }
}
List<String> hallazgos = new List<String>();
Integer revisados = 0;
for (String obj : objetos) {
  Schema.SObjectType t = gd.get(obj.toLowerCase());
  if (t == null) { continue; }
  Schema.DescribeSObjectResult d = t.getDescribe();
  Map<String, Schema.FieldSet> fss = d.fieldSets.getMap();
  if (fss.isEmpty()) { continue; }
  Map<String, Schema.SObjectField> campos = d.fields.getMap();
  for (String fsName : fss.keySet()) {
    revisados++;
    List<String> muertos = new List<String>();
    for (Schema.FieldSetMember m : fss.get(fsName).getFields()) {
      String path = m.getFieldPath();
      if (!path.contains('.') && !campos.containsKey(path.toLowerCase())) {
        muertos.add(path);
      }
    }
    if (!muertos.isEmpty()) {
      hallazgos.add(d.getName() + '.' + fsName + ' => ' + String.join(muertos, ','));
    }
  }
}
System.debug('REVISADOS=' + revisados + ' ROTOS=' + hallazgos.size());
System.debug('DETALLE:: ' + String.join(hallazgos, ' ;; '));
