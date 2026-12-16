-- Optimización SEO basada en consultas reales de Search Console.
BEGIN;

UPDATE articles
SET title = 'Cuenta bancaria en Chile para extranjeros: con y sin RUT (2026)',
    meta_description = 'Cómo abrir una cuenta bancaria en Chile siendo extranjero: opciones con RUT, sin RUT y con pasaporte. Requisitos y alternativas actualizadas para 2026.',
    updated_at = '2026-12-16T00:00:00-03:00'::timestamptz
WHERE slug = 'vivir-en-chile/cuenta-bancaria';

COMMIT;
