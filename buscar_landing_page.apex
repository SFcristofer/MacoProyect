// Busca cualquier campo relacionado con la pantalla inicial / landing page
// en los objetos de Consumer Goods Cloud y del motor de sincronizacion.
Map<String, Schema.SObjectType> gd = Schema.getGlobalDescribe();
List<String> hallazgos = new List<String>();
Integer objetosRevisados = 0;
for (String n : gd.keySet()) {
  if (!n.startsWith('cgc_sync__') && !n.startsWith('cgcloud__') && n != 'user') { continue; }
  if (n.contains('changeevent') || n.contains('__share') || n.contains('sharingrule') || n.contains('__history')) { continue; }
  objetosRevisados++;
  Schema.DescribeSObjectResult d = gd.get(n).getDescribe();
  for (String c : d.fields.getMap().keySet()) {
    String lc = c.toLowerCase();
    if (lc.contains('landing') || lc.contains('cockpit') || lc.contains('startscreen')
        || lc.contains('start_screen') || lc.contains('homescreen') || lc.contains('home_screen')
        || lc.contains('mainmenu') || lc.contains('main_menu')) {
      hallazgos.add(d.getName() + '.' + d.fields.getMap().get(c).getDescribe().getName());
    }
  }
}
System.debug('OBJETOS=' + objetosRevisados + ' HALLAZGOS=' + hallazgos.size());
System.debug('CAMPOS:: ' + String.join(hallazgos, ' | '));
