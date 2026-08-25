// Items del Action Plan Template de Visita + publicacion - Proyecto MACO
ActionPlanTemplate tpl = [
    SELECT Id, Name, Status FROM ActionPlanTemplate
    WHERE UniqueName = 'MACO_Visita_CheckIn_CheckOut' LIMIT 1
];
ActionPlanTemplateVersion ver = [
    SELECT Id, Version, Status FROM ActionPlanTemplateVersion
    WHERE ActionPlanTemplateId = :tpl.Id ORDER BY Version DESC LIMIT 1
];
System.debug('Template ' + tpl.Id + ' version ' + ver.Id + ' status ' + ver.Status);

Map<String, String> pasos = new Map<String, String>{
    'MACO_APV_01_CheckIn'    => 'Check-In en tienda',
    'MACO_APV_02_Inventario' => 'Levantamiento de inventario y existencias',
    'MACO_APV_03_Pedido'     => 'Captura de pedido o cotizacion',
    'MACO_APV_04_CheckOut'   => 'Check-Out y cierre de visita'
};
List<String> orden = new List<String>{
    'MACO_APV_01_CheckIn', 'MACO_APV_02_Inventario',
    'MACO_APV_03_Pedido', 'MACO_APV_04_CheckOut'
};

Set<String> yaExisten = new Set<String>();
for (ActionPlanTemplateItem i : [
    SELECT UniqueName FROM ActionPlanTemplateItem
    WHERE ActionPlanTemplateVersionId = :ver.Id
]) {
    yaExisten.add(i.UniqueName);
}

List<ActionPlanTemplateItem> nuevos = new List<ActionPlanTemplateItem>();
Integer pos = 1;
for (String uk : orden) {
    if (!yaExisten.contains(uk)) {
        nuevos.add(new ActionPlanTemplateItem(
            ActionPlanTemplateVersionId = ver.Id,
            Name = pasos.get(uk),
            UniqueName = uk,
            ItemEntityType = 'Task',
            DisplayOrder = pos,
            IsRequired = true,
            IsActive = true
        ));
    }
    pos++;
}
if (!nuevos.isEmpty()) {
    insert nuevos;
    System.debug('Items insertados: ' + nuevos.size());
} else {
    System.debug('Items ya existian, nada que insertar');
}

if (ver.Status != 'Final') {
    ver.Status = 'Final';
    update ver;
    System.debug('Version publicada (Final)');
}

for (ActionPlanTemplateItem i : [
    SELECT Name, DisplayOrder, ItemEntityType, IsRequired, IsActive
    FROM ActionPlanTemplateItem WHERE ActionPlanTemplateVersionId = :ver.Id
    ORDER BY DisplayOrder
]) {
    System.debug('  ' + i.DisplayOrder + '. ' + i.Name + ' [' + i.ItemEntityType + ']');
}
