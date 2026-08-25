# Briefing: `configureStartScreen_Decision` bloquea el onboarding de la app offline de Consumer Goods Cloud

Necesito una segunda opinión sobre un error que bloquea la app móvil offline de Salesforce
Consumer Goods Cloud. Abajo va todo lo verificado, con evidencia, y lo que ya quedó descartado.
Por favor no repitas las vías ya cerradas: si crees que una conclusión está mal, dilo y explica
qué prueba la refutaría.

## El error

Durante el onboarding, en el paso "Downloading More Data", la app muestra un diálogo
"Error occurred. Please ask your Administrator." y se detiene. La barra de progreso sigue
avanzando por detrás (el contador de paquetes sube), pero el diálogo bloquea todo y nunca
llega a la pantalla principal.

En `cgc_sync__Sync_Mobile_App_Log__c` (Log_Level 1200) aparece, y es el ÚNICO error del intento:

```
00000351 action configureStartScreen_Decision failed. CallStack:
Error: No next action found for action: configureStartScreen_Decision halting execution.
```

El campo `cgc_sync__Details__c` de ese registro viene **null**: no hay stack ni contexto extra.

## Entorno

- Org: sandbox `maco--dev2`, Org Id 00DWD00000DHWVR2A5, API v67.0
- Paquetes: Consumer Goods Cloud (`cgcloud`) 262.3, CG Cloud Mobile Sync (`cgc_sync`) 262.1
- Deployment Package en uso: SMADP-000005 "Plantilla fix 2.0", tipo `Complete RTA`,
  estado Published, asignado a All
- Dispositivo que falla: Samsung SM-G998B, app **262.0006.00 (326080500)**,
  instalación SMAI-000022
- Dispositivo que SÍ completó onboarding en el pasado: moto g54 5G, app **262.0005.00 (326071500)**
- Usuario: `promotor@maco.com`, perfil System Administrator, idioma `en_US`, locale `es_MX`,
  `cgcloud__Mobility_Sales_Org__c` = 0001, `cgcloud__Sales_Org__c` = 0001,
  ligado a `cgcloud__Sales_Organization_User__c` de la Sales Org 0001
- Permission sets del usuario: ActionPlans, CGCProcessingServicesRegisterPsl, CGCRetailAndTPMMgmtPsl,
  ConsumerGoodsCloudServicePsl, LightningRetailExecutionStarterPsl, Sync_User,
  CGCloud_Retail_Hybrid_User, Mobile_FLS_Bypass, MACO_Movilidad_FLS

## Cronología (UTC)

- **16/08 ~12:12** — último onboarding EXITOSO de este mismo dispositivo. Sin este error.
- **16/08 18:40–18:51** — se añaden 3 picklist toggles nuevos sobre el objeto managed
  `cgc_sync__Picklist_Toggle_Addon__c` (DomPrdState, DomPrdStatusType, DomBpaSalesRelevant),
  se mapean en Setup y se corre `PicklistAttributesMappingBatch`.
  El repositorio `cgc_sync__Sync_Mobile_App_PL_Repo__c` pasa de 3576 a 3664 valores.
  NOTA: los valores de DomPrdStatusType (0-9) son una INFERENCIA nuestra, no un dato documentado.
- **16/08 20:08** — se reemplaza el zip del tema móvil (`cgc_sync__Sync_Mobile_App_Theme__c`).
- **16/08 (mismo día)** — se crea el primer ActionPlanTemplate de la org
  (type Retail, TargetEntityType Visit, publicado) y se cambian 2 Order Templates de
  `Creation_Platform__c` = Laptop a Both.
- **17/08 01:10–01:16** — se crea y asigna el permission set MACO_Movilidad_FLS (FLS de lectura a
  Account.Fax, AnnualRevenue, Rating, Ownership, OperatingHoursId y Contact.Description).
  Se revierten unos fieldsets y se resellan los timestamps de metadata.
- **17/08 ~01:20–01:30** — se asigna el Visit Template "On Premise / Sales" a 85 visitas de agosto
  que no tenían ninguno (pasan de 4 a 89 visitas con template).
- **17/08 01:35 aprox** — el usuario BORRA los datos locales del dispositivo y relanza el onboarding.
- **17/08 01:37:40** — PRIMERA aparición del error en toda la historia de la org.
- 01:42, 01:47, 01:49, 01:50, 01:56 — se repite en cada reintento.

Detalle importante: entre el onboarding exitoso del 16/08 y el primer fallo NO hubo ningún otro
onboarding desde cero. Así que cualquiera de los cambios listados pudo introducirlo sin que nos
enteráramos hasta ahora.

## Ya descartado, con evidencia

1. **Roles móviles en conflicto.** El usuario tenía a la vez `CGCloud_Retail_Sales_User`,
   `CGCloud_Retail_Route_Sales_User` y `CGCloud_Retail_Hybrid_User`. Se dejó solo Hybrid y se
   resellaron timestamps. **El error persistió idéntico.**
2. **El tema móvil.** Se puso `isActive=false` e `isDefault=false` en el único tema
   (`Them default`, modificado el 16/08 20:08) y se resellaron timestamps.
   **El error persistió idéntico.**
3. **Sincronización de datos.** No es problema de descarga: el sync FSOD previo
   (SH-0000000130) terminó `Synchronized`, `Sync_Success = true`. En el tablero Device Status
   Overview el semáforo Sync está VERDE y Business Logic VERDE; solo Framework está en ROJO.
4. **FLS de los campos de movilidad.** Un barrido sobre los fieldsets `cgcloud__MobilityRelevant`
   confirma 0 campos sin acceso para este usuario tras el permission set.
   (Este fue un bug real y anterior: la consulta SQL del binario fallaba con
   `no such column: Account.Fax` porque el campo estaba oculto por FLS. Eso YA está resuelto.)
5. **Subir el nivel de log del dispositivo.** Se puso `minSubmitLogLevel` y `minCacheLogLevel` a 100
   y `Trace_Mode_On = true` en la instalación. El reintento siguiente subió **un solo registro**
   de log: el mismo error. La app parece fallar antes de aplicar la configuración de trazas.

## Configuración actual relevante

- `cgc_sync__Sync_Mobile_App_Component__c`: **0 registros en la org**. No sé si es lo normal
  (que los componentes viajen dentro del binario) o si es justo lo que falta.
- Hay **3 Deployment Packages Published y asignados a All** simultáneamente: SMADP-000001
  "CG consumer goods", SMADP-000002 "ConsumerGoods" y SMADP-000005 "Plantilla fix 2.0".
  Los tres son `Complete RTA`. El dispositivo está tomando el 000005.
- `cgc_sync__Sync_Message_Translation__c`: 0 registros (sin traducciones cargadas).
- Datos en la org: 5 Accounts, 89 Visits (todas con template y `Distribution_Relevant = true`),
  0 registros de `cgcloud__Order__c`, 21 Visit Templates, 43 Order Templates.

## Lo que preguntamos

1. ¿Qué evalúa exactamente `configureStartScreen_Decision` en la app offline de CG Cloud, y qué
   configuración de la org determina sus ramas? Es decir: ¿qué valor está devolviendo algo
   inesperado para que no encuentre "next action"?
2. ¿Tener 3 Deployment Packages publicados y asignados a All puede provocar esto?
3. Los 0 registros en `cgc_sync__Sync_Mobile_App_Component__c`, ¿son normales para un paquete
   `Complete RTA` o indican que falta publicar algo?
4. ¿Puede un picklist toggle con valores inventados (DomPrdStatusType, valores 0-9 inferidos por
   nosotros) romper una decisión del framework de arranque?
5. ¿Hay forma de obtener el detalle real de esa decisión (logs locales del dispositivo, modo
   desarrollador, RPC) sin depender de que la app suba logs, dado que falla antes?
6. La diferencia de versión de app entre el dispositivo que arrancó bien (262.0005.00) y el que
   falla (262.0006.00), ¿es una pista relevante o ruido?

## Restricción importante

La app móvil de CG Cloud es un binario nativo de Salesforce: no se programa ni se le mete código.
Lo único configurable desde la org es metadata y datos (fieldsets, named queries, order templates,
action plans, toggles de picklist, tema, deployment packages). Cualquier propuesta tiene que caber
en eso, o bien concluir que hace falta abrir caso con Salesforce Support.
