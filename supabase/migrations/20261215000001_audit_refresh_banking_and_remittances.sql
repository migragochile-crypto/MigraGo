-- Auditoría editorial de diciembre de 2026.
-- Corrige atribuciones bancarias, evita promesas no verificables y sincroniza
-- las fechas visibles de revisión con la última comprobación editorial.
BEGIN;

UPDATE articles SET
  title = 'Cuenta bancaria para extranjeros en Chile: requisitos y opciones 2026',
  h1 = 'Cómo abrir una cuenta bancaria siendo extranjero en Chile',
  meta_description = 'Revisa qué documentos suelen pedir los bancos en Chile, qué puedes hacer con cédula vigente y qué alternativas evaluar antes de abrir una cuenta local.',
  content = $content$
<p>Abrir una cuenta en Chile depende del producto, de tu documento vigente y de las políticas del banco. No existe un requisito único para todos los extranjeros: confirma siempre las condiciones directamente con la institución antes de trasladarte o entregar documentación.</p>

<h2>Si tienes cédula de identidad chilena vigente</h2>
<p>La cédula de identidad para extranjeros vigente contiene tu RUN y suele ser el documento principal para solicitar productos financieros. El banco puede pedir además comprobante de domicilio, contrato o liquidaciones de sueldo, antigüedad laboral, antecedentes comerciales u otros datos según el producto y tu perfil.</p>

<h2>CuentaRUT de BancoEstado</h2>
<p>BancoEstado informa que las personas chilenas o extranjeras mayores de 18 años pueden solicitar CuentaRUT con cédula de identidad nacional vigente. También señala que no se necesitan requisitos de renta ni antecedentes comerciales para ese producto. La contratación digital y sus condiciones operativas deben confirmarse en la aplicación o canal oficial de BancoEstado.</p>
<p><a href="https://nwm.bancoestado.cl/content/bancoestado-public/cl/es/home/home/productos-/cuentas/cuentarut.html" target="_blank" rel="noopener noreferrer">Revisar requisitos oficiales de CuentaRUT en BancoEstado</a>.</p>

<h2>MACHBANK y otras cuentas digitales</h2>
<p>MACHBANK pertenece al ecosistema de Bci, no a BancoEstado. Sus requisitos, disponibilidad y proceso de contratación pueden cambiar; la cédula vigente y la validación de identidad son elementos relevantes. No la presentes como una cuenta que se pueda abrir solo con RUT o sin documentación local sin comprobar antes las condiciones oficiales.</p>
<p><a href="https://ayuda.machbank.cl/hc/es/articles/115013183127--Necesito-tener-cuenta-Bci-para-tener-cuenta-MACHBANK" target="_blank" rel="noopener noreferrer">Consultar la ayuda oficial de MACHBANK</a>.</p>

<h2>Si todavía no tienes cédula o RUT chileno</h2>
<p>Las alternativas para una persona recién llegada dependen de la identidad que el proveedor acepte, de la residencia, del país de origen y del tipo de operación. Una billetera, tarjeta prepago o servicio de remesas no equivale necesariamente a una cuenta bancaria chilena. No afirmamos que una plataforma acepte pasaporte extranjero sin confirmarlo directamente con su proveedor.</p>
<p>Mientras completas tu documentación, puedes usar una tarjeta internacional o un servicio de remesas disponible para tu ruta, comparar sus comisiones y conservar los comprobantes. Evita entregar datos falsos o utilizar la cuenta de otra persona.</p>

<h2>¿Puedo abrir una cuenta antes de llegar a Chile?</h2>
<p>No hay una regla única para todos los productos. Los bancos y fintechs definen sus propios controles de identidad, residencia y contratación. Revisa el producto específico antes de viajar: una cuenta internacional o una billetera extranjera no garantiza que después puedas abrir una cuenta bancaria chilena.</p>

<h2>Qué comparar antes de elegir</h2>
<ul>
  <li>Documento y tipo de residencia que acepta la institución.</li>
  <li>Costos de mantención, transferencias y uso internacional.</li>
  <li>Límites de saldo, abonos y retiros.</li>
  <li>Requisitos de renta, domicilio y antigüedad laboral.</li>
  <li>Canales de soporte y procedimiento para bloquear el producto.</li>
</ul>

<h2>Fuentes y fecha de revisión</h2>
<p>Contenido revisado el 15 de diciembre de 2026. Las condiciones bancarias pueden cambiar; confirma los requisitos en el sitio oficial del banco o proveedor antes de solicitar una cuenta.</p>
$content$,
  faq_items = '[
    {"q":"¿Puede una persona extranjera solicitar CuentaRUT?","a":"BancoEstado informa que las personas extranjeras mayores de 18 años pueden solicitarla con cédula de identidad nacional vigente. Confirma el proceso vigente y la validación requerida en el canal oficial."},
    {"q":"¿MACHBANK pertenece a BancoEstado?","a":"No. MACHBANK pertenece al ecosistema de Bci. Sus requisitos y condiciones deben revisarse directamente con MACHBANK."},
    {"q":"¿Puedo abrir una cuenta bancaria sin cédula chilena?","a":"No existe una respuesta general. Depende del producto y de la política del proveedor. Una billetera o tarjeta prepago no equivale necesariamente a una cuenta bancaria chilena."},
    {"q":"¿Puedo abrir una cuenta desde mi país?","a":"Depende del producto. Los controles de identidad, residencia y contratación varían entre instituciones; confirma la opción concreta antes de viajar."}
  ]'::jsonb,
  updated_at = '2026-12-15T00:00:00-03:00'::timestamptz
WHERE slug = 'vivir-en-chile/cuenta-bancaria';

-- Corrige atribuciones heredadas en guías relacionadas sin cambiar sus
-- requisitos propios ni presentar fintechs como bancos.
UPDATE articles
SET content = replace(
              replace(
                replace(
                  replace(content,
                    'MACH (BancoEstado digital)', 'MACHBANK (Bci)'),
                    'MACH (BancoEstado)', 'MACHBANK (Bci)'),
                    'MACH (app de BancoEstado)', 'MACHBANK (de Bci)'),
                    'MACH: aplicación digital de BancoEstado.', 'MACHBANK: cuenta digital de Bci; revisa sus requisitos vigentes.'),
    updated_at = '2026-12-15T00:00:00-03:00'::timestamptz
WHERE content ILIKE '%MACH%BancoEstado%';

UPDATE articles
SET content = replace(content, 'Contenido revisado el 25 de septiembre de 2026.', 'Contenido revisado el 15 de diciembre de 2026.'),
    updated_at = '2026-12-15T00:00:00-03:00'::timestamptz
WHERE slug = 'vivir-en-chile/remesas';

-- Incorpora la actualización oficial de SERMIG publicada en diciembre de
-- 2026 sobre la salida del país según la situación migratoria.
UPDATE articles
SET content = content || $exit$

<h2>Si necesitas salir de Chile</h2>
<p>Antes de viajar, revisa tu situación migratoria y las instrucciones oficiales para la salida. Si tienes una multa pendiente, un permiso vencido, una residencia en trámite, una orden de expulsión u otra medida vigente, el procedimiento puede variar. SERMIG explica los pasos según cada situación y mantiene la información operativa en su sitio oficial.</p>
<p><a href="https://serviciomigraciones.cl/como-realizar-la-salida-de-chile-segun-la-situacion-migratoria/" target="_blank" rel="noopener noreferrer">Revisar cómo realizar la salida de Chile según tu situación migratoria</a>.</p>
$exit$,
    updated_at = '2026-12-15T00:00:00-03:00'::timestamptz
WHERE slug = 'autodenuncia'
  AND content NOT LIKE '%cómo realizar la salida de Chile según tu situación migratoria%';

COMMIT;
