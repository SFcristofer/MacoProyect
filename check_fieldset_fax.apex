Map<String, Schema.SObjectType> gd = Schema.getGlobalDescribe();
Schema.SObjectType t = gd.get('account');
Schema.DescribeSObjectResult d = t.getDescribe();
Map<String, Schema.FieldSet> fss = d.fieldSets.getMap();
System.debug('ACCOUNT_FIELDSETS=' + fss.keySet());
Map<String, Schema.SObjectField> campos = d.fields.getMap();
System.debug('CAMPOS_TIENE_FAX=' + campos.containsKey('fax'));
Schema.FieldSet fs = fss.get('cgcloud__MobilityRelevant');
System.debug('FS_ENCONTRADO=' + (fs != null));
if (fs != null) {
  for (Schema.FieldSetMember m : fs.getFields()) {
    String p = m.getFieldPath();
    if (!campos.containsKey(p.toLowerCase())) { System.debug('MUERTO=' + p); }
  }
}
