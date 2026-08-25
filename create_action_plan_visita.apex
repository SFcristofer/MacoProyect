// Action Plan Template para Visitas (Check-In / Check-Out) - Proyecto MACO
// Baseline: los pasos definitivos los debe confirmar MACO (sesion As-Is pendiente).

ActionPlanTemplate tpl;
List<ActionPlanTemplate> existing = [
    SELECT Id, Status FROM ActionPlanTemplate WHERE UniqueName = 'MACO_Visita_CheckIn_CheckOut' LIMIT 1
];

if (existing.isEmpty()) {
    tpl = new ActionPlanTemplate(
        Name = 'MACO - Visita Check-In / Check-Out',
        UniqueName = 'MACO_Visita_CheckIn_CheckOut',
        ActionPlanType = 'Retail',
        TargetEntityType = 'Visit',
        Description = 'Pasos obligatorios de la visita en campo. Baseline inicial, pendiente de confirmar con MACO.',
        IsAdHocItemCreationEnabled = false
    );
    insert tpl;
    System.debug('Template creado: ' + tpl.Id);
} else {
    tpl = existing[0];
    System.debug('Template ya existia: ' + tpl.Id);
}

List<ActionPlanTemplateVersion> vers = [
    SELECT Id, Version, Status FROM ActionPlanTemplateVersion
    WHERE ActionPlanTemplateId = :tpl.Id ORDER BY Version DESC
];
System.debug('Versiones encontradas: ' + vers.size());
for (ActionPlanTemplateVersion v : vers) {
    System.debug('  v' + v.Version + ' id=' + v.Id + ' status=' + v.Status);
}
