-- =====================================================================
-- Orienta PUCE · seed.sql · DATOS DE EJEMPLO 100 % FICTICIOS
--
-- Sirven para que el panel de administración (admin.html) muestre gráficos al probarlo.
-- Ningún nombre, teléfono ni correo corresponde a una persona real (dominio example.com,
-- reservado para ejemplos). No cargar en la base de producción con datos reales.
--
-- Uso: después de database/schema.sql → Supabase → SQL Editor → pegar y Run.
-- Para borrarlos: ver el bloque "LIMPIEZA" al final.
-- =====================================================================

-- Sesiones del test (3 completadas, 1 en curso)
insert into public.test_sessions
  (session_id, started_at, completed_at, status, device_type, browser, screen_resolution,
   selected_domain, skills_selected, ranked_careers, top_career, total_duration_seconds)
values
  ('demo-0001', now() - interval '3 days', now() - interval '3 days' + interval '7 minutes', 'completed',
   'mobile', 'Chrome', '390x844', 'ingenieria',
   '["logica", "tecnologia"]'::jsonb,
   '[{"key":"sistemas","name":"Ingeniería en Sistemas de Información","matchPct":92},
     {"key":"ciencia-datos","name":"Ciencia de Datos","matchPct":85},
     {"key":"civil","name":"Ingeniería Civil","matchPct":70}]'::jsonb,
   'Ingeniería en Sistemas de Información', 420),
  ('demo-0002', now() - interval '2 days', now() - interval '2 days' + interval '9 minutes', 'completed',
   'desktop', 'Firefox', '1920x1080', 'salud',
   '["cuidado", "biologia"]'::jsonb,
   '[{"key":"enfermeria","name":"Enfermería","matchPct":88},
     {"key":"nutricion","name":"Nutrición y Dietética","matchPct":80},
     {"key":"fisioterapia","name":"Fisioterapia","matchPct":74}]'::jsonb,
   'Enfermería', 540),
  ('demo-0003', now() - interval '1 day', now() - interval '1 day' + interval '6 minutes', 'completed',
   'mobile', 'Safari', '375x667', 'humanidades',
   '["comunicacion", "creatividad"]'::jsonb,
   '[{"key":"comunicacion","name":"Comunicación","matchPct":90},
     {"key":"diseno","name":"Diseño Gráfico","matchPct":82},
     {"key":"literatura","name":"Literatura","matchPct":71}]'::jsonb,
   'Comunicación', 360),
  ('demo-0004', now() - interval '2 hours', null, 'in_progress',
   'mobile', 'Chrome', '412x915', null, null, null, null, null);

-- Embudo del test
insert into public.telemetry_events (session_id, event_name, step, payload, created_at) values
  ('demo-0001', 'step_transition', 'screening',      '{}'::jsonb, now() - interval '3 days'),
  ('demo-0001', 'step_transition', 'results',        '{}'::jsonb, now() - interval '3 days' + interval '5 minutes'),
  ('demo-0001', 'step_transition', 'test_completed', '{"durationSeconds":420}'::jsonb, now() - interval '3 days' + interval '7 minutes'),
  ('demo-0002', 'step_transition', 'screening',      '{}'::jsonb, now() - interval '2 days'),
  ('demo-0002', 'step_transition', 'test_completed', '{"durationSeconds":540}'::jsonb, now() - interval '2 days' + interval '9 minutes'),
  ('demo-0003', 'step_transition', 'screening',      '{}'::jsonb, now() - interval '1 day'),
  ('demo-0003', 'step_transition', 'test_completed', '{"durationSeconds":360}'::jsonb, now() - interval '1 day' + interval '6 minutes'),
  ('demo-0004', 'step_transition', 'screening',      '{}'::jsonb, now() - interval '2 hours');

-- Preguntas a Aurelio
insert into public.aurelio_queries (session_id, career_key, query_text, answer_preview, source) values
  ('demo-0001', 'sistemas',     '¿Qué materias tengo en primer semestre?', 'En primer semestre verás…', 'local_engine'),
  ('demo-0002', 'enfermeria',   '¿Hay jornada nocturna?',                   'Según la información oficial…', 'local_engine'),
  ('demo-0003', 'comunicacion', '¿En qué puedo trabajar al graduarme?',     'El campo laboral incluye…', 'ai');

-- Contactos (FICTICIOS)
insert into public.student_leads (session_id, full_name, institution, phone, email, preferred_career) values
  ('demo-0001', 'Estudiante Demo Uno',  'Colegio Ficticio A', '0990000001', 'demo1@example.com', 'Ingeniería en Sistemas de Información'),
  ('demo-0002', 'Estudiante Demo Dos',  'Colegio Ficticio B', '0990000002', 'demo2@example.com', 'Enfermería'),
  ('demo-0003', 'Estudiante Demo Tres', 'Colegio Ficticio C', '0990000003', 'demo3@example.com', 'Comunicación');

-- Un error de ejemplo
insert into public.error_logs (session_id, error_message, error_stack, url) values
  ('demo-0004', 'TypeError: ejemplo de error ficticio', 'at test.js:1:1', '/test.html');

-- ---------------------------------------------------------------------
-- LIMPIEZA (descomentar para borrar los datos de ejemplo)
-- ---------------------------------------------------------------------
-- delete from public.telemetry_events where session_id like 'demo-%';
-- delete from public.aurelio_queries  where session_id like 'demo-%';
-- delete from public.student_leads    where session_id like 'demo-%';
-- delete from public.error_logs       where session_id like 'demo-%';
-- delete from public.test_sessions    where session_id like 'demo-%';
