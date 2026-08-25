// Equivalente por Apex al boton "Force Client Metadata Update" de la lista de
// Deployment Packages: resetea todos los timestamps de metadata para que los
// dispositivos vuelvan a descargar la metadata completa en el siguiente sync.
List<cgc_sync__Sync_Metadata_Changes__c> regs = [
  SELECT Id, cgc_sync__Identifier__c
  FROM cgc_sync__Sync_Metadata_Changes__c
];
Datetime ahora = System.now();
for (cgc_sync__Sync_Metadata_Changes__c r : regs) {
  r.cgc_sync__DeploymentTimeStamp__c = ahora;
  r.cgc_sync__MobilityThemesTimeStamp__c = ahora;
  r.cgc_sync__NamedQueriesTimeStamp__c = ahora;
  r.cgc_sync__NftsTimeStamp__c = ahora;
  r.cgc_sync__SyncConfigurationTimeStamp__c = ahora;
  r.cgc_sync__TrackedObjectDescribeTimeStamp__c = ahora;
  r.cgc_sync__TrackedObjectSettingsTimeStamp__c = ahora;
  r.cgc_sync__TranslationTimeStamp__c = ahora;
}
update regs;
System.debug('ACTUALIZADOS=' + regs.size() + ' AHORA=' + ahora);
