-- Segunda pasada editorial: corrige referencias salariales y fechas visibles
-- en artículos publicados. No modifica rangos de arriendo o costo de vida.
BEGIN;

UPDATE articles
SET content = replace(content, 'Sueldo mínimo legal:</strong> actualmente sobre $500.000 CLP mensuales', 'Ingreso mínimo legal:</strong> $553.553 CLP desde mayo de 2026'),
    updated_at = '2026-12-16T00:00:00-03:00'::timestamptz
WHERE is_published = TRUE AND content LIKE '%Sueldo mínimo legal:%500.000%';

UPDATE articles
SET content = replace(content, 'Sueldo mínimo: $500.000 CLP mensuales (2026).', 'Ingreso mínimo mensual: $553.553 CLP desde mayo de 2026.'),
    updated_at = '2026-12-16T00:00:00-03:00'::timestamptz
WHERE is_published = TRUE AND content LIKE '%Sueldo mínimo: $500.000 CLP mensuales (2026)%';

UPDATE articles
SET content = replace(content, 'Sueldo mínimo: $500.000 CLP mensual (2026).', 'Ingreso mínimo mensual: $553.553 CLP desde mayo de 2026.'),
    updated_at = '2026-12-16T00:00:00-03:00'::timestamptz
WHERE is_published = TRUE AND content LIKE '%Sueldo mínimo: $500.000 CLP mensual (2026)%';

UPDATE articles
SET content = replace(content, 'El sueldo mínimo es $500.000 CLP en 2026.', 'El ingreso mínimo mensual es $553.553 CLP desde mayo de 2026.'),
    updated_at = '2026-12-16T00:00:00-03:00'::timestamptz
WHERE is_published = TRUE AND content LIKE '%El sueldo mínimo es $500.000 CLP en 2026.%';

UPDATE articles
SET content = replace(content, 'El sueldo mínimo en 2026 es $500.000 CLP.', 'El ingreso mínimo mensual en 2026 es $553.553 CLP desde mayo.'),
    updated_at = '2026-12-16T00:00:00-03:00'::timestamptz
WHERE is_published = TRUE AND content LIKE '%El sueldo mínimo en 2026 es $500.000 CLP.%';

UPDATE articles
SET content = replace(content, 'El sueldo mínimo en Chile en 2026 es de <strong>$500.000 CLP mensuales</strong>', 'El ingreso mínimo mensual en Chile es de <strong>$553.553 CLP desde mayo de 2026</strong>'),
    updated_at = '2026-12-16T00:00:00-03:00'::timestamptz
WHERE is_published = TRUE AND content LIKE '%El sueldo mínimo en Chile en 2026 es de <strong>$500.000 CLP mensuales</strong>%';

UPDATE articles
SET content = replace(content, 'El sueldo mínimo mensual en Chile es de <strong>$500.000 CLP</strong> en 2026', 'El ingreso mínimo mensual en Chile es de <strong>$553.553 CLP desde mayo de 2026</strong>'),
    updated_at = '2026-12-16T00:00:00-03:00'::timestamptz
WHERE is_published = TRUE AND content LIKE '%El sueldo mínimo mensual en Chile es de <strong>$500.000 CLP</strong> en 2026%';

UPDATE articles
SET faq_items = replace(
                  replace(faq_items::text,
                    'El sueldo mínimo es $500.000 CLP en 2026',
                    'El ingreso mínimo mensual es $553.553 CLP desde mayo de 2026'),
                  'El sueldo mínimo en 2026 es $500.000 CLP',
                  'El ingreso mínimo mensual en 2026 es $553.553 CLP desde mayo')::jsonb,
    updated_at = '2026-12-16T00:00:00-03:00'::timestamptz
WHERE is_published = TRUE
  AND (faq_items::text LIKE '%El sueldo mínimo es $500.000 CLP en 2026%'
    OR faq_items::text LIKE '%El sueldo mínimo en 2026 es $500.000 CLP%');

-- Actualiza la fecha de revisión visible solo en las páginas auditadas.
UPDATE articles
SET content = replace(content, '30 de septiembre de 2026', '16 de diciembre de 2026'),
    updated_at = '2026-12-16T00:00:00-03:00'::timestamptz
WHERE slug IN (
  'residencia-temporal',
  'residencia-definitiva',
  'nacionalizacion',
  'problemas-migratorios/multas-migratorias'
)
AND content LIKE '%30 de septiembre de 2026%';

COMMIT;
