// 1. Crear Plantilla de Plan de Acción
ActionPlanTemplate apt = new ActionPlanTemplate(
    Name = 'Visita Promotor Mako',
    ActionPlanType = 'Industries',
    TargetEntityType = 'Visit',
    Status = 'Draft'
);
insert apt;

// Cambiar estado a Publicado (Final)
apt.Status = 'Final';
update apt;

// 2. Obtener la Visita de prueba generada anteriormente
Visit v = [SELECT Id FROM Visit WHERE Status = 'Planned' LIMIT 1];

// 3. Obtener la versión generada de la plantilla
ActionPlanTemplateVersion aptv = [SELECT Id FROM ActionPlanTemplateVersion WHERE ActionPlanTemplateId = :apt.Id LIMIT 1];

// 4. Crear el Action Plan y asociarlo a la Visita
ActionPlan ap = new ActionPlan(
    Name = 'Plan Ejecucion Tienda',
    ActionPlanTemplateVersionId = aptv.Id,
    ActionPlanType = 'Industries',
    TargetId = v.Id,
    StartDate = Date.today()
);
insert ap;

System.debug('Plantilla y Action Plan creados y asignados exitosamente a la Visita.');
