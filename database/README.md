# Base de datos

| Archivo | Para qué |
| --- | --- |
| `schema.sql` | Crea las 7 tablas, índices, funciones y permisos (RLS). Es la unión, en orden, de `supabase/migrations/*.sql`. |
| `seed.sql` | Datos de ejemplo **100 % ficticios** para probar el panel. Incluye al final cómo borrarlos. |

Orden: `schema.sql` → `seed.sql` (opcional). Se ejecutan en **Supabase → SQL Editor** o con `psql "$DATABASE_URL" -f ...`.
Las migraciones de `supabase/migrations/` siguen siendo la fuente para `supabase db push`; si cambian, regenerar `schema.sql`.
