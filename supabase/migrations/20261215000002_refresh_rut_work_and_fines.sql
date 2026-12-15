-- Segunda revisión editorial de diciembre de 2026.
-- Actualiza cifras laborales, precisa el uso de RUT/RUN y enlaza la tabla
-- vigente de aranceles y sanciones de SERMIG.
BEGIN;

UPDATE articles
SET content = replace(
              replace(
                replace(
                  replace(content,
                    'El sueldo mínimo es $500.000 CLP en 2026.',
                    'El ingreso mínimo mensual vigente desde el 1 de mayo de 2026 es $553.553 CLP para trabajadores mayores de 18 y hasta 65 años. Desde el 1 de enero de 2027 corresponde revisar el reajuste legal.'),
                    'El sueldo mínimo en 2026 es $500.000 CLP',
                    'El ingreso mínimo mensual vigente desde mayo de 2026 es $553.553 CLP'),
                    'El sueldo mínimo mensual en Chile es de <strong>$500.000 CLP</strong> en 2026',
                    'El ingreso mínimo mensual en Chile es de <strong>$553.553 CLP desde mayo de 2026</strong>'),
                    'Sueldo mínimo: $500.000 CLP mensual (2026)',
                    'Sueldo mínimo: $553.553 CLP mensual desde mayo de 2026'),
    updated_at = '2026-12-15T00:00:00-03:00'::timestamptz
WHERE is_published = TRUE
  AND (content LIKE '%El sueldo mínimo es $500.000 CLP en 2026.%'
    OR content LIKE '%El sueldo mínimo en 2026 es $500.000 CLP%'
    OR content LIKE '%El sueldo mínimo mensual en Chile es de <strong>$500.000 CLP</strong> en 2026%'
    OR content LIKE '%Sueldo mínimo: $500.000 CLP mensual (2026)%');

UPDATE articles
SET faq_items = replace(faq_items::text, 'El sueldo mínimo es $500.000 CLP en 2026.', 'El ingreso mínimo mensual vigente desde mayo de 2026 es $553.553 CLP para trabajadores mayores de 18 y hasta 65 años.')::jsonb,
    updated_at = '2026-12-15T00:00:00-03:00'::timestamptz
WHERE is_published = TRUE
  AND faq_items::text LIKE '%El sueldo mínimo es $500.000 CLP en 2026.%';

UPDATE articles
SET title = replace(title, '$500.000', '$553.553'),
    meta_description = replace(meta_description, '$500.000', '$553.553'),
    updated_at = '2026-12-15T00:00:00-03:00'::timestamptz
WHERE is_published = TRUE
  AND (title LIKE '%$500.000%' OR meta_description LIKE '%$500.000%');

UPDATE articles SET
  title = 'RUT y RUN para extranjeros en Chile: cuándo corresponde cada uno',
  h1 = 'RUT para extranjeros en Chile: qué número necesitas y cómo obtenerlo',
  meta_description = 'Diferencia el RUN de la cédula, el RUT tributario y los casos en que una persona extranjera sin residencia debe inscribirse ante el SII.',
  content = $content$
<p>En Chile, RUT y RUN suelen referirse al mismo número de identificación, pero cumplen funciones distintas según la institución. La cédula de identidad para extranjeros incorpora un RUN asignado por el Registro Civil; el SII utiliza ese número para identificar tributariamente a las personas residentes. Una persona extranjera sin domicilio o residencia puede necesitar inscribirse en el RUT por razones tributarias, de inversión o actividad económica específicas.</p>

<h2>RUT, RUN y cédula: la diferencia práctica</h2>
<ul>
  <li><strong>RUN:</strong> número de identificación nacional asignado por el Registro Civil.</li>
  <li><strong>RUT:</strong> identificación utilizada por el SII para fines tributarios; en residentes normalmente coincide con el RUN.</li>
  <li><strong>Cédula de identidad para extranjeros:</strong> documento que acredita identidad y contiene el RUN de la persona extranjera residente.</li>
</ul>

<h2>Si tienes una residencia aprobada</h2>
<p>Después de activar el permiso que corresponda, debes realizar el trámite de identificación ante el Registro Civil dentro del plazo indicado. La cédula contiene tu número de identificación y permite actualizar tus datos ante empleadores, bancos y otras instituciones.</p>
<p>Los requisitos, la reserva de hora, el costo y el plazo de entrega pueden cambiar. Revisa siempre la información del <a href="https://www.registrocivil.cl/" target="_blank" rel="noopener noreferrer">Registro Civil</a> antes de acudir.</p>

<h2>Si no tienes domicilio o residencia en Chile</h2>
<p>El SII contempla la inscripción de personas extranjeras sin domicilio ni residencia cuando realizan actividades o inversiones que causan o pueden causar impuestos. En esos casos pueden existir requisitos de representación, documentación y actividad económica. No es un trámite general para cualquier turista ni reemplaza la cédula de identidad para extranjeros.</p>
<p><a href="https://www.sii.cl/servicios_online/1031-1032.html" target="_blank" rel="noopener noreferrer">Revisar la inscripción y obtención de RUT en el SII</a>.</p>

<h2>¿Puedo trabajar solo con un RUT?</h2>
<p>El número por sí solo no demuestra que tengas autorización para trabajar. La habilitación depende de tu permiso migratorio, de un certificado de residencia en trámite u otra autorización aplicable. Antes de comenzar, confirma la condición laboral en SERMIG y con tu empleador.</p>

<h2>Qué no debes asumir</h2>
<ul>
  <li>Obtener un número de RUT no garantiza la apertura de una cuenta bancaria.</li>
  <li>Un RUT tributario no reemplaza la cédula de identidad para extranjeros.</li>
  <li>La inscripción en el SII no concede residencia ni autorización laboral.</li>
  <li>Los costos y plazos del Registro Civil deben comprobarse en la fuente oficial antes de iniciar el trámite.</li>
</ul>

<h2>Fuentes y fecha de revisión</h2>
<p>Contenido revisado el 15 de diciembre de 2026. Consulta el <a href="https://www.sii.cl/destacados/educacion/ciclo_vida_contribuyente/paso_01.html" target="_blank" rel="noopener noreferrer">SII</a> y el <a href="https://www.registrocivil.cl/" target="_blank" rel="noopener noreferrer">Registro Civil</a> para las condiciones vigentes.</p>
$content$,
  faq_items = '[
    {"q":"¿RUT y RUN son lo mismo?","a":"En la práctica suelen coincidir para una persona residente, pero RUN es el término del Registro Civil y RUT es el utilizado por el SII para fines tributarios."},
    {"q":"¿Todo extranjero puede obtener un RUT provisorio en el SII?","a":"No. El SII contempla la inscripción según la situación tributaria, la residencia y la actividad o inversión. No es un trámite general para turistas."},
    {"q":"¿El RUT me autoriza a trabajar?","a":"No. La autorización depende del permiso migratorio o certificado que habilite actividades remuneradas."},
    {"q":"¿La cédula de extranjero contiene el RUN?","a":"Sí. La cédula de identidad para extranjeros incorpora el número asignado por el Registro Civil."}
  ]'::jsonb,
  updated_at = '2026-12-15T00:00:00-03:00'::timestamptz
WHERE slug = 'vivir-en-chile/rut-extranjero';

UPDATE articles
SET content = content || $fees$

<h2>Aranceles y valores vigentes</h2>
<p>Las multas se calculan según la causal, los días de infracción y la reincidencia. Los aranceles de trámites migratorios son una materia distinta y pueden actualizarse por resolución. Antes de pagar, revisa la tabla y los valores publicados por SERMIG.</p>
<p><a href="https://serviciomigraciones.cl/aranceles-migratorios/" target="_blank" rel="noopener noreferrer">Consultar aranceles migratorios oficiales</a> y <a href="https://serviciomigraciones.cl/declarar-infraccion/" target="_blank" rel="noopener noreferrer">declaración de infracción y cálculo de multa</a>.</p>
$fees$,
    updated_at = '2026-12-15T00:00:00-03:00'::timestamptz
WHERE slug = 'problemas-migratorios/multas-migratorias'
  AND content NOT LIKE '%Aranceles y valores vigentes%';

UPDATE articles
SET updated_at = '2026-12-15T00:00:00-03:00'::timestamptz
WHERE slug IN ('vivir-en-chile/trabajar-en-chile', 'vivir-en-chile/costo-de-vida', 'problemas-migratorios/multas-migratorias');

COMMIT;
