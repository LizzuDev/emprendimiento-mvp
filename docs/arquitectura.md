# Arquitectura y modelo de datos · Orienta PUCE

## Arquitectura

![Arquitectura](diagramas/arquitectura.png)

- **Frontend estático** (HTML, CSS y JavaScript puro, sin compilación), publicado en Render. Todo el test, el cálculo del Top 3, los mini-retos y la mayoría de respuestas de Aurelio se ejecutan en el navegador con los datos oficiales de `data/puce/` y `js/data/`.
- **Supabase** guarda la telemetría anónima del test, las preguntas a Aurelio, los contactos que el estudiante decide enviar y los errores. El navegador usa la clave **publicable** y solo puede **insertar** (Row Level Security). Leer y borrar está reservado a los usuarios de la tabla `admins`, que entran al panel con Supabase Auth.
- **Edge Function `aurelio-chat`** recibe solo las preguntas que el motor local no puede responder, consulta la caché (`aurelio_cache`) y, si no hay respuesta guardada, llama a Groq (respaldo: Gemini). Las claves de la IA viven como *secrets* de Supabase, nunca en el navegador.
- **Microsoft Clarity** registra mapas de calor y sesiones anónimas.

Fuente editable del diagrama: [`diagramas/arquitectura.mmd`](diagramas/arquitectura.mmd).

## Modelo de datos

![Modelo de datos](diagramas/modelo-datos.png)

| Tabla | Contenido | Quién escribe | Quién lee |
| --- | --- | --- | --- |
| `test_sessions` | Una fila por test: dispositivo, macroárea, Top 3, duración, estado | Público (insert) y función `complete_test_session()` | Admins |
| `telemetry_events` | Pasos del test (embudo) y clics | Público | Admins |
| `aurelio_queries` | Preguntas a Aurelio y origen de la respuesta | Público | Admins |
| `student_leads` | Contacto que el estudiante decide enviar | Público | Admins |
| `error_logs` | Errores de JavaScript del navegador | Público | Admins |
| `admins` | Usuarios autorizados a ver el panel | Solo desde el SQL Editor | — |
| `aurelio_cache` | Respuestas de la IA reutilizables | Solo la Edge Function | Solo la Edge Function |

`session_id` es un identificador aleatorio que enlaza las filas de un mismo test (no hay claves foráneas a propósito, para que los eventos se guarden aunque falle el registro inicial).

Script de creación: [`../database/schema.sql`](../database/schema.sql) · Datos ficticios: [`../database/seed.sql`](../database/seed.sql). Fuente del diagrama: [`diagramas/modelo-datos.mmd`](diagramas/modelo-datos.mmd).
