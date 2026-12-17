import Link from 'next/link'
import type { Metadata } from 'next'
import JsonLd from '@/components/seo/JsonLd'
import { organizationSchema, webSiteSchema } from '@/lib/seo/schemas'
import { SILOS, PAISES, HERRAMIENTAS_LIST, MAIN_SILOS } from '@/lib/content/silos'
import { SITE_URL } from '@/lib/constants'
import { isIndexableArticleSlug, isIndexableToolSlug } from '@/lib/seo/indexing'
import MigrationRouteFinder from '@/components/home/MigrationRouteFinder'

export const metadata: Metadata = {
  title: 'MigraGo — Orientación migratoria para avanzar con claridad',
  description:
    'MigraGo reúne guías, información migratoria y herramientas gratuitas para acompañarte en cada etapa de tu vida en Chile.',
  alternates: { canonical: SITE_URL },
}

const SILO_ICONS: Record<string, string> = {
  'residencia-temporal': '🛂',
  'residencia-definitiva': '🏠',
  autodenuncia: '📋',
  nacionalizacion: '🇨🇱',
  'vivir-en-chile': '🌆',
  'problemas-migratorios': '⚠️',
}

export default function HomePage() {
  const siloEntries = MAIN_SILOS.map((slug) => [slug, SILOS[slug]] as const).filter(([, config]) => config)
  const paisEntries = Object.entries(PAISES).filter(([slug]) => isIndexableArticleSlug(slug))
  const featuredTools = HERRAMIENTAS_LIST.filter((tool) => isIndexableToolSlug(tool.slug))

  return (
    <>
      <JsonLd schema={organizationSchema()} />
      <JsonLd schema={webSiteSchema()} />

      {/* Hero */}
      <section className="bg-primary px-4 py-16 text-white lg:py-24">
        <div className="max-w-4xl mx-auto text-center">
          <h1 className="text-4xl font-bold leading-tight tracking-tight sm:text-5xl lg:text-6xl">
            Orientación migratoria para avanzar con claridad
          </h1>
          <p className="mt-6 text-lg lg:text-xl text-white/90 max-w-3xl mx-auto leading-relaxed">
            MigraGo reúne guías, información migratoria y herramientas gratuitas para acompañarte
            en cada etapa.{' '}
            <span className="text-white/70">
              Basado en Ley 21.325 y normativa oficial del SERMIG.
            </span>
          </p>
          <form
            action="/buscar"
            method="get"
            role="search"
            className="mx-auto mt-8 flex max-w-2xl flex-col gap-3 rounded-2xl border border-white/15 bg-white/10 p-2 backdrop-blur sm:flex-row"
          >
            <label htmlFor="home-search" className="sr-only">Buscar una respuesta en MigraGo</label>
            <div className="relative flex-1">
              <svg
                aria-hidden="true"
                className="absolute left-4 top-1/2 h-5 w-5 -translate-y-1/2 text-gray-400"
                fill="none"
                stroke="currentColor"
                viewBox="0 0 24 24"
              >
                <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="m21 21-4.35-4.35m1.35-5.65a7 7 0 1 1-14 0 7 7 0 0 1 14 0Z" />
              </svg>
              <input
                id="home-search"
                name="q"
                type="search"
                minLength={2}
                maxLength={120}
                placeholder="Escribe tu situación: visa vencida, RUT, cuenta bancaria…"
                className="h-14 w-full rounded-xl border-0 bg-white pl-12 pr-4 text-base text-gray-900 outline-none ring-accent transition placeholder:text-gray-400 focus:ring-4"
              />
            </div>
            <button type="submit" className="h-14 rounded-xl bg-accent px-6 font-semibold text-white transition hover:bg-accent-dark">
              Buscar
            </button>
          </form>
          <div className="mt-10 flex flex-col sm:flex-row justify-center gap-4">
            <Link
              href="#orientador"
              className="bg-accent hover:bg-accent-dark text-white font-semibold px-8 py-4 rounded-2xl transition-colors text-base min-w-[220px]"
            >
              Orientar mi situación
            </Link>
            <Link
              href="/residencia-temporal"
              className="border border-white/20 text-white font-semibold px-8 py-4 rounded-2xl transition-colors text-base hover:bg-white/10"
            >
              Ver permisos de residencia
            </Link>
          </div>
          <div className="mt-10 grid gap-3 sm:grid-cols-3 text-left">
            <div className="rounded-3xl border border-white/15 bg-white/5 px-4 py-4 text-sm text-white/90">
              <strong className="block font-semibold text-white">Fuentes oficiales</strong>
              Ley 21.325, SERMIG, PDI y Registro Civil. Citamos la fuente en cada artículo.
            </div>
            <div className="rounded-3xl border border-white/15 bg-white/5 px-4 py-4 text-sm text-white/90">
              <strong className="block font-semibold text-white">Herramientas gratuitas</strong>
              Calculadoras de plazos, checklists y simuladores interactivos.
            </div>
            <div className="rounded-3xl border border-white/15 bg-white/5 px-4 py-4 text-sm text-white/90">
              <strong className="block font-semibold text-white">Inventario editorial priorizado</strong>
              Destacamos las guías con mejor cobertura y dejamos fuera las que siguen en revisión.
            </div>
          </div>
        </div>
      </section>

      <MigrationRouteFinder />

      <section className="border-y border-emerald-900/10 bg-[#eef7e8] px-4 py-8">
        <div className="mx-auto flex max-w-5xl flex-col gap-5 sm:flex-row sm:items-center sm:justify-between">
          <div>
            <p className="text-xs font-bold uppercase tracking-[0.14em] text-emerald-800">Dinero y primeros pasos</p>
            <h2 className="mt-1 text-2xl font-bold text-gray-900">¿Necesitas enviar o recibir dinero internacionalmente?</h2>
            <p className="mt-2 max-w-2xl text-sm leading-6 text-gray-600">
              Revisa las opciones, los costos y el monto final antes de elegir cómo transferir.
            </p>
          </div>
          <Link
            href="/vivir-en-chile/remesas"
            className="inline-flex min-h-12 shrink-0 items-center justify-center rounded-xl bg-[#163300] px-6 py-3 text-sm font-bold text-white transition hover:bg-[#285500]"
          >
            Ver guía para enviar dinero →
          </Link>
        </div>
      </section>

      {/* Silos */}
      <section className="py-16 px-4 bg-surface">
        <div className="max-w-7xl mx-auto">
          <h2 className="text-2xl lg:text-3xl font-bold text-gray-900 text-center mb-3">
            ¿Qué necesitas hacer?
          </h2>
          <p className="text-gray-500 text-center mb-10">
            Selecciona el tema que corresponde a tu situación
          </p>
          <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-5">
            {siloEntries.map(([slug, config]) => (
              <Link
                key={slug}
                href={`/${slug}`}
                className="group bg-white hover:border-primary border border-border rounded-2xl p-6 transition-all hover:shadow-md"
              >
                <div className="text-4xl mb-3">{SILO_ICONS[slug]}</div>
                <h3 className="font-semibold text-lg text-gray-900 group-hover:text-primary transition-colors">
                  {config.label}
                </h3>
                <p className="mt-2 text-sm text-gray-500 leading-relaxed">{config.description}</p>
                <div className="mt-4 flex items-center text-primary text-sm font-medium">
                  Ver guía
                  <svg
                    className="w-4 h-4 ml-1 group-hover:translate-x-1 transition-transform"
                    fill="none"
                    stroke="currentColor"
                    viewBox="0 0 24 24"
                  >
                    <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M9 5l7 7-7 7" />
                  </svg>
                </div>
              </Link>
            ))}
          </div>
        </div>
      </section>

      {/* Países */}
      <section className="py-16 px-4">
        <div className="max-w-7xl mx-auto">
          <h2 className="text-2xl lg:text-3xl font-bold text-gray-900 text-center mb-3">
            Información por país de origen
          </h2>
          <p className="text-gray-500 text-center mb-10">
            Requisitos y contexto específico según tu nacionalidad
          </p>
          <div className="grid grid-cols-2 sm:grid-cols-3 lg:grid-cols-5 gap-3">
            {paisEntries.map(([slug, config]) => (
              <Link
                key={slug}
                href={`/paises/${slug}`}
                className="flex flex-col items-center gap-2 bg-white border border-border hover:border-primary rounded-xl p-4 text-center transition-all hover:shadow-sm group"
              >
                <span className="text-3xl">{config.flag}</span>
                <span className="text-sm font-medium text-gray-700 group-hover:text-primary transition-colors">
                  {config.label}
                </span>
              </Link>
            ))}
          </div>
        </div>
      </section>

      {/* Herramientas */}
      <section className="py-16 px-4 bg-surface">
        <div className="max-w-7xl mx-auto">
          <h2 className="text-2xl lg:text-3xl font-bold text-gray-900 text-center mb-3">
            Herramientas interactivas
          </h2>
          <p className="text-gray-500 text-center mb-10">
            Explora categorías, revisa fechas de referencia y prepara tu documentación
          </p>
          <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-5">
            {featuredTools.map((tool) => (
              <Link
                key={tool.slug}
                href={`/herramientas/${tool.slug}`}
                className="group bg-white border border-border hover:border-primary rounded-xl p-5 transition-all hover:shadow-sm"
              >
                <span className="text-2xl">{tool.icon}</span>
                <p className="mt-2 font-medium text-gray-900 group-hover:text-primary transition-colors">
                  {tool.label}
                </p>
              </Link>
            ))}
            <Link
              href="/herramientas"
              className="flex items-center justify-center border-2 border-dashed border-gray-300 hover:border-primary rounded-xl p-5 text-gray-500 hover:text-primary transition-colors font-medium"
            >
              Ver todas las herramientas →
            </Link>
          </div>
        </div>
      </section>

      {/* E-E-A-T */}
      <section className="py-16 px-4">
        <div className="max-w-4xl mx-auto text-center">
          <h2 className="text-2xl font-bold text-gray-900 mb-8">¿Por qué confiar en esta guía?</h2>
          <div className="grid grid-cols-1 sm:grid-cols-3 gap-6">
            {[
              {
                icon: '🔎',
                title: 'Proceso transparente',
                desc: 'Te contamos quién mantiene el contenido, cómo usamos IA y si una guía cuenta o no con revisión jurídica.',
              },
              {
                icon: '🔄',
                title: 'Actualización constante',
                desc: 'Revisamos el contenido regularmente. Cada página muestra la fecha de última actualización.',
              },
              {
                icon: '📖',
                title: 'Lenguaje claro',
                desc: 'Sin jerga legal innecesaria. Explicamos cada trámite como si fuera la primera vez que lo escuchas.',
              },
            ].map(({ icon, title, desc }) => (
              <div key={title} className="bg-surface rounded-xl p-6">
                <div className="text-3xl mb-3">{icon}</div>
                <h3 className="font-semibold text-gray-900 mb-2">{title}</h3>
                <p className="text-sm text-gray-600 leading-relaxed">{desc}</p>
              </div>
            ))}
          </div>
          <p className="mt-8 text-sm text-gray-400">
            MigraGo es dirigido por Marcelo Arancibia y utiliza IA como apoyo editorial. No somos
            abogados ni representamos al Gobierno de Chile. Para asesoría legal personalizada,
            consulta con un profesional especialista en inmigración.
          </p>
          <nav aria-label="Información y recursos de MigraGo" className="mt-6 flex flex-wrap justify-center gap-x-5 gap-y-2 text-sm">
            <Link href="/acerca" className="text-primary underline underline-offset-2 hover:text-primary-dark">
              Conoce al responsable editorial
            </Link>
            <Link href="/metodologia" className="text-primary underline underline-offset-2 hover:text-primary-dark">
              Consulta nuestra metodología
            </Link>
            <Link href="/glosario" className="text-primary underline underline-offset-2 hover:text-primary-dark">
              Explora el glosario migratorio
            </Link>
          </nav>
        </div>
      </section>
    </>
  )
}
