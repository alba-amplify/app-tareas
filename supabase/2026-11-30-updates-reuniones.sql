-- ============================================================
--  Updates: resúmenes de las reuniones del 23/11 al 30/11/2026
--  (notas de Gemini). Se puede ejecutar varias veces: no duplica.
-- ============================================================

with alba as (
  select id from public.profiles where lower(email) = 'alba@amplifyesp.com' limit 1
),
nuevas (title, description, links, table_data, created_at) as (
  values
  (
    'Reunión · WIP Amplify ES · 23/11',
    $t$Precio y estrategia del Intensivo: se cambia el calendario a enero y se ajusta la parte comercial.

• Precio: no se baja (se habló de 49 €). El problema es de comunicación: los leads creen que pagan solo por dos llamadas y no por un mes de comunidad.
• Calendario: la comunidad del Intensivo pasa al 10/01–10/02. Hasta entonces, lista de espera (orgánico y pago) nutrida por WhatsApp.
• Embudo: se quitan los botones de pago, se ajustan los copys y se pausan las campañas hasta tener creatividades nuevas.
• Objetivo del primer mes: casos de éxito sólidos, no ingresos.
• Ventas: no se abren plazas 1 a 1; se priorizan las llamadas grupales. Más reuniones periódicas del equipo comercial.$t$,
    '[{"label":"Notas de Gemini","url":"https://docs.google.com/document/d/1OP1eQtcy2PgPvYRLdEpnlwL9n23WMu3AV1Tv_x_76uA/edit?tab=t.ye2l1eo3u1xx"}]'::jsonb,
    $j${"columns":["Quién","Próximo paso"],"rows":[
      ["Alessio","Arreglar el acceso de Sara a la comunidad de WhatsApp"],
      ["Equipo","Cambiar las fechas del Intensivo a enero y quitar los botones de pago"],
      ["Equipo","Crear la lista de espera del Intensivo (grupo de WhatsApp)"],
      ["Alessio","Automatizar la publicación de resultados de clientes en historias"],
      ["Laura","Actualizar carruseles y anuncios hacia la lista de espera"],
      ["Zak","Contactar con el lead italiano interesado en el banco de contenido"],
      ["Equipo","Compartir resúmenes de llamadas y puntos de dolor de la semana"],
      ["Equipo","Revisar con Sara la cualificación de leads del Typeform"]]}$j$::jsonb,
    '2026-11-23T12:30:00+01:00'::timestamptz
  ),
  (
    'Reunión · Daily · 24/11',
    $t$Accesos, estrategia de anuncios y tráfico orgánico para la meta del mes.

• Accesos: se revisaron los fallos en contratos y las invitaciones enviadas. Todos confirman que tienen sus accesos.
• Anuncios: pocas llamadas y registros caros. Se mantienen los informes actuales mientras se completa la transición.
• Orgánico y contratos: se rehace la landing para convertir mejor y se ofrecen alternativas de pago a un prospecto internacional.$t$,
    '[{"label":"Notas de Gemini","url":"https://docs.google.com/document/d/1NtbzxXHedwDPfG6Kazf6f-rp9ujJouMAxIL1gYO_He0/edit?tab=t.cputw5qh1vh0"}]'::jsonb,
    $j${"columns":["Quién","Próximo paso"],"rows":[
      ["Zak","Revisar el acceso a Workable y confirmar la invitación"],
      ["Alba","Rehacer la landing antigua con su estructura y vídeo, con el diseño nuevo del Intensivo"],
      ["Alba","Compartir la landing antigua con Alessio para compararlas"],
      ["Alba","Llamada con Zak para enseñarle a enviar contratos desde HighLevel"],
      ["Zak","Pasar a Alessio el Instagram del cliente italiano"],
      ["Alessio","Contactar al cliente italiano para cerrar el programa de monetización"],
      ["Fernando","Subir el documento de leads a la carpeta CRM Closers de Drive y dejar el enlace en comentarios"],
      ["Alessio","Avisar a Sara con antelación si hay un nuevo CTA «comenta Amplify» en historias"]]}$j$::jsonb,
    '2026-11-24T10:00:00+01:00'::timestamptz
  ),
  (
    'Reunión · Daily · 25/11',
    $t$Campaña en pausa, foco en orgánico y cambios en el embudo.

• Campaña del Intensivo: parada por costes altos. Foco temporal en orgánico para cerrar el mes. Alba ha rehecho una landing para Instagram.
• Embudo y leads: los closers detectan leads dispersos, así que se cambia el formulario de onboarding. Los no cualificados irán al producto de 1.497.
• Automatización y presupuesto: automatizaciones de accesos a Circle en los próximos días. El presupuesto de anuncios queda retenido hasta terminar los cambios.
• Hay landings caídas: se investiga su origen y se redirigen los enlaces de los CTA.$t$,
    '[{"label":"Notas de Gemini","url":"https://docs.google.com/document/d/1ruSGdvjGeQgDpeQnyOu5sTOFpgOJZpuWef3Ud1YJkqg/edit?tab=t.yv845wawun73"}]'::jsonb,
    $j${"columns":["Quién","Próximo paso"],"rows":[
      ["Alba","Crear la landing nueva con casos de éxito y formulario que segmente a los leads"],
      ["Alba","Conectar el formulario con GoHighLevel y automatizar el acceso al producto tras la compra"],
      ["Alessio","Investigar las landings caídas y hablar con Marco para recuperar los enlaces de los CTA"],
      ["Alessio","Pedir a Cloud que entre en Slack y localice la web de GoHighLevel; informar a Alba"],
      ["Alba","Actualizar los enlaces de todos los CTA cuando se resuelva lo de la página"],
      ["Alba","Hacer los cambios en la landing nueva y avisar a Alessio"],
      ["Equipo","Redirigir todas las URLs pendientes cuando estén localizadas"]]}$j$::jsonb,
    '2026-11-25T10:00:00+01:00'::timestamptz
  ),
  (
    'Reunión · Daily · 26/11',
    $t$Métricas bajas, Instagram y lista de espera.

• Resultados: el día anterior solo hubo 9 CTA por la baja participación. Vuelven los formatos de regalo que funcionaron antes.
• Instagram: el algoritmo penaliza las historias sin enganche temprano. Las landings usan ya la versión del vídeo más emocional.
• Intensivo: se propone enfocarlo como lista de espera, porque la audiencia no está para procesos complejos. Semana dispersa por elecciones y Black Friday.$t$,
    '[{"label":"Notas de Gemini","url":"https://docs.google.com/document/d/1d2yu3j5XW_k8yQfdUC8SBfHCdLmtSLdxFNMpo8yB8Aw/edit?tab=t.9pkvcrlpt3i"}]'::jsonb,
    $j${"columns":["Quién","Próximo paso"],"rows":[
      ["Sara","Trabajar al máximo los 9 CTA compartidos en historias"],
      ["Alessio","Hacer un regalo en historias esta semana, como en formatos anteriores"],
      ["Laura","Cambiar la landing de anuncios y orgánico por la del vídeo"]]}$j$::jsonb,
    '2026-11-26T10:00:00+01:00'::timestamptz
  ),
  (
    'Reunión · Update desarrollo · 30/11',
    $t$Nuevo CRM y propuesta comercial.

• CRM: el actual falla constantemente y la integración está fragmentada. Se propone hacer uno nuevo desde cero, con migración segura de las bases de datos (Airtable) y mejora del servidor en Vercel.
• Plazo: una semana de desarrollo desde que haya servidor.
• Propuesta comercial de 1.450 enviada a Lisa.$t$,
    '[{"label":"Notas de Gemini","url":"https://docs.google.com/document/d/1ThyvTIZlpYAd8M3LIp9m3ASGAoVpVCORbEdEH5MC6m8/edit?tab=t.pps2tn9u5en3"}]'::jsonb,
    $j${"columns":["Quién","Próximo paso"],"rows":[
      ["Alba","Dar a Flor acceso a Slack, Circle y Zapier"],
      ["Alba","Preparar y enviar a Lisa la propuesta con el presupuesto detallado"],
      ["Alba","Pasar a Flor los vídeos de Carlos, los enlaces del proyecto y el contexto del CRM actual"],
      ["Flor","Revisar las automatizaciones de GoHighLevel para replicarlas en el nuevo CRM"],
      ["Flor","Desarrollar el nuevo CRM unificado y migrar los datos históricos de Airtable"],
      ["Alba","Organizar las tareas y el contexto del proyecto en el panel para Flor"]]}$j$::jsonb,
    '2026-11-30T18:00:00+01:00'::timestamptz
  )
)
insert into public.resources (board, title, description, links, table_data, category, created_by, created_at, updated_at)
select 'updates', n.title, n.description, n.links, n.table_data, 'Reuniones', (select id from alba), n.created_at, n.created_at
from nuevas n
where not exists (
  select 1 from public.resources r where r.board = 'updates' and r.title = n.title
);

select title, category, created_at from public.resources
where board = 'updates' and category = 'Reuniones' order by created_at;
