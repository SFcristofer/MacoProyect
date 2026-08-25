// Auditoria sistematica de la configuracion de sincronizacion.
// Comprueba, para cada objeto ACTIVO, que el objeto existe y que el fieldset que su
// configuracion declara existe de verdad. Un fieldset inexistente = objeto que no baja
// al dispositivo, sin ningun error visible.
Map<String, Schema.SObjectType> gd = Schema.getGlobalDescribe();
List<String> sinObjeto = new List<String>();
List<String> sinFieldset = new List<String>();
Integer activos = 0;

for (cgc_sync__Sync_Tracked_Object_Config__c c : [
  SELECT cgc_sync__Object_Api_Name__c, cgc_sync__Fieldset_Name_List__c, cgc_sync__Active__c
  FROM cgc_sync__Sync_Tracked_Object_Config__c
  WHERE cgc_sync__Active__c = true
  LIMIT 2000
]) {
  activos++;
  String obj = c.cgc_sync__Object_Api_Name__c;
  if (String.isBlank(obj)) { continue; }
  Schema.SObjectType t = gd.get(obj.toLowerCase());
  if (t == null) {
    sinObjeto.add(obj);
    continue;
  }
  if (String.isBlank(c.cgc_sync__Fieldset_Name_List__c)) { continue; }
  Map<String, Schema.FieldSet> fss = t.getDescribe().fieldSets.getMap();
  for (String fs : c.cgc_sync__Fieldset_Name_List__c.split(',')) {
    String nombre = fs.trim().toLowerCase();
    if (String.isBlank(nombre)) { continue; }
    if (!fss.containsKey(nombre)) {
      sinFieldset.add(obj + ' -> ' + fs.trim());
    }
  }
}

System.debug('ACTIVOS=' + activos);
System.debug('SIN_OBJETO=' + sinObjeto.size() + ' :: ' + String.join(sinObjeto, ', '));
System.debug('SIN_FIELDSET=' + sinFieldset.size() + ' :: ' + String.join(sinFieldset, ' | '));
