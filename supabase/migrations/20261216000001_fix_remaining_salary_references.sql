-- Corrección editorial: reemplaza referencias al ingreso mínimo que aún
-- mostraban $500.000 después del reajuste vigente desde mayo de 2026.
BEGIN;

-- Página detectada en la revisión pública: trabajo-contrato.
-- El reemplazo se limita a esta página para no alterar rangos de presupuesto
-- que también pueden contener $500.000 como costo de vida.
UPDATE articles
SET content = replace(
              replace(
                replace(content,
                  'Para 2026-2026, el sueldo mínimo mensual es de $500.000 CLP aprox.',
                  'Desde el 1 de mayo de 2026, el ingreso mínimo mensual es de $553.553 CLP para trabajadores mayores de 18 y hasta 65 años.'),
                'Para 2026-2026, el sueldo mínimo mensual es de <strong>$500.000 CLP aprox.</strong>',
                'Desde el 1 de mayo de 2026, el ingreso mínimo mensual es de <strong>$553.553 CLP</strong> para trabajadores mayores de 18 y hasta 65 años.'),
              '$500.000 CLP aprox.', '$553.553 CLP'),
    updated_at = '2026-12-16T00:00:00-03:00'::timestamptz
WHERE slug = 'vivir-en-chile/trabajo-contrato'
  AND content LIKE '%500.000%';

-- Normaliza otras fórmulas editoriales de sueldo mínimo que podían quedar
-- en artículos publicados de clusters antiguos.
UPDATE articles
SET content = replace(
              replace(
                replace(
                  replace(
                    replace(content,
                      'El sueldo mínimo es $500.000 CLP en 2026',
                      'El ingreso mínimo mensual es $553.553 CLP desde mayo de 2026'),
                    'El sueldo mínimo en 2026 es $500.000 CLP',
                    'El ingreso mínimo mensual en 2026 es $553.553 CLP desde mayo'),
                  'Sueldo mínimo: $500.000 CLP mensuales (2026)',
                  'Ingreso mínimo mensual: $553.553 CLP desde mayo de 2026'),
                'Sueldo mínimo: $500.000 CLP mensual (2026)',
                'Ingreso mínimo mensual: $553.553 CLP desde mayo de 2026'),
              'El sueldo mínimo mensual en Chile es de <strong>$500.000 CLP</strong> en 2026',
              'El ingreso mínimo mensual en Chile es de <strong>$553.553 CLP desde mayo de 2026</strong>'),
    updated_at = '2026-12-16T00:00:00-03:00'::timestamptz
WHERE is_published = TRUE
  AND (content LIKE '%El sueldo mínimo es $500.000 CLP en 2026%'
    OR content LIKE '%El sueldo mínimo en 2026 es $500.000 CLP%'
    OR content LIKE '%Sueldo mínimo: $500.000 CLP mensuales (2026)%'
    OR content LIKE '%Sueldo mínimo: $500.000 CLP mensual (2026)%'
    OR content LIKE '%El sueldo mínimo mensual en Chile es de <strong>$500.000 CLP</strong> en 2026%');

UPDATE articles
SET title = replace(title, '$500.000', '$553.553'),
    meta_description = replace(meta_description, '$500.000', '$553.553'),
    updated_at = '2026-12-16T00:00:00-03:00'::timestamptz
WHERE is_published = TRUE
  AND (title LIKE '%$500.000%' OR meta_description LIKE '%$500.000%');

COMMIT;
