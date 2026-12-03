# Orienta PUCE

> **Descubre tu carrera ideal en 10 minutos.** Orientación vocacional para estudiantes de 3.° de Bachillerato y aspirantes de 17 a 21 años: un test corto de intereses, un Top 3 de carreras de la PUCE, mini-retos con materias reales de primer semestre y Aurelio, un asistente que responde con datos oficiales.

Proyecto de **Emprendimiento Tecnológico (NRC 2667)** · Ingeniería en Sistemas de Información · PUCE · Aprendizaje-servicio con **Fe y Alegría**.

---

## Pruébalo

| | |
| --- | --- |
| **Aplicación publicada** | **https://emprendimiento-mvp.onrender.com/** (funciona en celular y computadora, no requiere instalar nada) |
| **Panel de administración** | https://emprendimiento-mvp.onrender.com/admin.html |
| **Video de demostración (≈3 min)** | https://www.youtube.com/watch?v=t7AE_z4LNlQ |
| **Página del proyecto** | https://alejandrofloreslu.github.io/landing-ovp/ |

### Usuarios de prueba

| Rol | Cómo entrar | Qué puede ver |
| --- | --- | --- |
| Estudiante / aspirante | **No necesita cuenta.** Abrir la aplicación y tocar «Comenzar test vocacional». | Test, Top 3, mini-retos, malla curricular y Aurelio. |
| Docente u orientador | **No necesita cuenta.** Usa la misma vista del estudiante para acompañarlo. | Lo mismo que el estudiante. |
| Administrador | Correo: `COMPLETAR` · Contraseña: `COMPLETAR` (cuenta solo para la demo) | Panel con métricas del test, preguntas a Aurelio y contactos. |

> La cuenta de administrador de prueba **solo ve datos ficticios** (ver `database/seed.sql`). Su contraseña es exclusiva de esta demo y no se usa en ningún otro servicio.

## Capturas

| Inicio | Test (fase 1) | Test (fase 2) | Top 3 |
| --- | --- | --- | --- |
| ![Inicio](docs/capturas/01-inicio.png) | ![Fase 1](docs/capturas/02-test-fase1.png) | ![Fase 2](docs/capturas/03-test-fase2.png) | ![Top 3](docs/capturas/04-resultados-top3.png) |

| Mini-reto | Aurelio | Malla curricular | Panel (login) |
| --- | --- | --- | --- |
| ![Mini-reto](docs/capturas/05-mini-reto.png) | ![Aurelio](docs/capturas/06-aurelio.png) | ![Malla](docs/capturas/08-malla.png) | ![Panel](docs/capturas/07-panel-login.png) |

## Qué problema resuelve

Los aspirantes eligen carrera «a ciegas»: los tests vocacionales tradicionales son largos (unas 70 preguntas) y dan diagnósticos genéricos, y las mallas curriculares son difíciles de entender. Eso aumenta el riesgo de desertar en las materias filtro del primer año. En la validación, 8 de 12 entrevistados dijeron que los tests generan más indecisión, y 32 de 40 estudiantes dejaron su contacto para el piloto.

**Para quién:** estudiantes de 3.° de Bachillerato (por ejemplo, de colegios de Fe y Alegría), sus docentes y familias, y la Dirección de Admisiones de la PUCE.

## Tecnologías y licencias

| Capa | Tecnología | Licencia / plan |
| --- | --- | --- |
| Frontend | HTML5, CSS3 y JavaScript puro (módulos nativos, sin compilación) | Código propio, MIT |
| Tipografías | Rubik y Open Sans (Google Fonts) | SIL Open Font License |
| Base de datos y login | Supabase (Postgres + Auth + RLS) | Servicio, plan gratuito |
| Asistente Aurelio | Motor local con datos oficiales PUCE + Edge Function `aurelio-chat` (Deno) | Código propio, MIT |
| IA para preguntas complejas | Groq (`openai/gpt-oss-120b` / `20b`), respaldo Google Gemini | Servicio, plan gratuito; modelos gpt-oss bajo Apache 2.0 |
| Analítica | Microsoft Clarity | Servicio gratuito |
| Hosting | Render (sitio estático) · GitHub Pages (página del proyecto) | Plan gratuito |
| Scripts de datos | Python 3 (biblioteca estándar) y Node.js | — |

No se usan librerías de npm ni de terceros dentro del código de la aplicación, así que no hay conflictos de licencia con MIT.

## Instalación local

### Requisitos

- Un navegador moderno (Chrome, Firefox, Edge o Safari).
- **Python 3.10+** (para un servidor local y los scripts de datos) o la extensión *Live Server* de VS Code.
- Para la base de datos y Aurelio con IA: una cuenta gratuita de [Supabase](https://supabase.com), la [CLI de Supabase](https://supabase.com/docs/guides/cli) y **Node.js 18+**.
- Opcional: una clave gratuita de [Groq](https://console.groq.com/keys).

### Pasos

```bash
# 1. Clonar
git clone https://github.com/LizzuDev/emprendimiento-mvp.git
cd emprendimiento-mvp

# 2. Variables de entorno (nunca se suben a GitHub)
cp .env.example .env        # completar los valores

# 3. Ver la aplicación sin base de datos (funciona igual, solo no guarda nada)
python3 -m http.server 8000
# abrir http://localhost:8000
```

### Crear la base de datos

1. Crear un proyecto en Supabase.
2. **SQL Editor** → pegar `database/schema.sql` → **Run**. (Con la CLI: `supabase link --project-ref <ref>` y `supabase db push`.)
3. Opcional, para tener datos de ejemplo ficticios: pegar `database/seed.sql` → **Run**.
4. Crear el administrador: **Authentication → Users → Add user** y luego
   ```sql
   insert into public.admins (user_id) select id from auth.users where email = 'correo-del-admin@ejemplo.com';
   ```
5. Copiar la **Project URL** y la **clave publicable** al inicio de `js/supabaseClient.js` (son públicas por diseño).

### Desplegar Aurelio con IA

```bash
supabase login
supabase link --project-ref <ref>
supabase secrets set --env-file .env          # GROQ_API_KEY, ALLOWED_ORIGINS, ...
supabase functions deploy aurelio-chat
```

Guía completa y solución de problemas: [`docs/supabase/README.md`](docs/supabase/README.md). Cómo se actualizan los datos oficiales de la PUCE: [`docs/aurelio/README.md`](docs/aurelio/README.md).

### Publicar

Es un sitio estático sin paso de compilación: en Render se crea un **Static Site** apuntando a este repositorio, con *Build command* vacío y *Publish directory* en la raíz del repositorio. También funciona en GitHub Pages o cualquier hosting de archivos.

## Documentación

| Documento | Enlace |
| --- | --- |
| Manual de usuario (PDF, para docentes y familias) | [`docs/Manual_de_usuario_Orienta_PUCE.pdf`](docs/Manual_de_usuario_Orienta_PUCE.pdf) |
| Video de demostración | https://www.youtube.com/watch?v=t7AE_z4LNlQ |
| Arquitectura y modelo de datos | [`docs/arquitectura.md`](docs/arquitectura.md) |
| Esquema y datos de ejemplo | [`database/`](database/) |
| Configuración de Supabase | [`docs/supabase/README.md`](docs/supabase/README.md) |
| Datos oficiales de Aurelio | [`docs/aurelio/README.md`](docs/aurelio/README.md) |
| Registro de uso de IA | [`USO_IA.md`](USO_IA.md) |
| Política de privacidad y términos | [`privacidad.html`](privacidad.html) · [`terminos.html`](terminos.html) |

## Costos mensuales

Hoy el proyecto cuesta **USD 0 al mes**: todo funciona en planes gratuitos.

| Servicio | Plan actual | Costo | Límites del plan gratuito | Si se supera |
| --- | --- | --- | --- | --- |
| Render (sitio estático) | Free | USD 0 | Ancho de banda incluido del espacio de trabajo (≈100 GB/mes) | Se cobra el tráfico extra (≈USD 15 por 100 GB) |
| Supabase (BD, login, Edge Function) | Free | USD 0 | 500 MB de base de datos, 5 GB de transferencia, 500 000 invocaciones de funciones/mes, 2 proyectos activos. **El proyecto se pausa tras 7 días sin actividad.** | Plan Pro: USD 25/mes |
| Groq (IA de Aurelio) | Free | USD 0 | 30 solicitudes/min, 1 000 solicitudes/día y 200 000 tokens/día por modelo | Plan Developer de pago por uso |
| Google Gemini (respaldo) | Free | USD 0 | Cuota gratuita variable según el modelo | Pago por uso |
| Microsoft Clarity | Gratuito | USD 0 | — | — |
| GitHub (código y Pages) | Free | USD 0 | Repositorio público; Pages ≈100 GB/mes | — |
| Dominio propio (opcional) | No contratado | ≈USD 10–15/año | — | — |

Costo variable estimado si se usa la IA de pago: **menos de USD 0,05 por aspirante**. La mayoría de preguntas a Aurelio se responden con el motor local (0 tokens) o con la caché, así que el plan gratuito de Groq alcanza para un piloto.

## Limitaciones conocidas y próximos pasos

**Limitaciones**

- **Supabase se pausa** si nadie usa la aplicación durante 7 días. El test sigue funcionando, pero no se guardan datos y Aurelio solo responde en «modo básico» hasta reactivar el proyecto desde el panel de Supabase.
- **Render (plan gratuito)** puede tardar unos segundos en la primera carga.
- Aurelio con IA depende del límite diario gratuito de Groq; si se agota, responde con el motor local.
- Algunas mallas internas difieren del brochure oficial de la PUCE; la pantalla de resultados usa los datos oficiales, y las diferencias están listadas en [`docs/aurelio/extraccion_oficial.md`](docs/aurelio/extraccion_oficial.md).
- Los mini-retos aún no han sido validados por los directores de carrera.
- La validación se hizo con 40 encuestas y 5 usuarias de Quito; no es una muestra representativa del país.
- En celulares muy pequeños algunos botones quedan ajustados (se agrandaron en la v0.3.0, pero conviene seguir probando).
- No hay usuarios con cuenta para estudiantes o docentes: el test es anónimo.

**Próximos pasos**

- Convenio piloto con la Dirección de Admisiones de la PUCE y validación de los mini-retos con directores de carrera.
- Más ejemplos prácticos en los mini-retos (pedido en las pruebas de usabilidad).
- Tablero de prospectos en Power BI e integración con el CRM de la universidad (2028).

## Estructura del repositorio

```
├── index.html, test.html      Landing y test vocacional
├── admin.html                 Panel de administración (requiere login)
├── privacidad.html, terminos.html
├── css/  js/  assets/         Estilos, lógica (test, Aurelio, telemetría) e ilustraciones
├── data/puce/                 Datos oficiales extraídos de puce.edu.ec
├── database/                  schema.sql y seed.sql (datos ficticios)
├── supabase/                  Migraciones y Edge Function aurelio-chat
├── scripts/                   Actualización de datos oficiales y verificación de Supabase
├── docs/                      Manual, arquitectura, capturas y guías técnicas
├── material-curso/            Material de clase (mallas en PDF, entregas, validación)
├── .env.example               Nombres de las variables de entorno
└── LICENSE                    Licencia MIT
```

`dist/` es la compilación de la versión anterior en React y se conserva solo como archivo.

## Equipo Developers CARF

| Integrante | Rol | Correo | GitHub |
| --- | --- | --- | --- |
| Joselyn Cadena | Product Manager | jlcadenac@puce.edu.ec | [@LizzuDev](https://github.com/LizzuDev) |
| Paúl Rosero | Líder técnico de desarrollo | paroseroc@puce.edu.ec | [@alex171215](https://github.com/alex171215) |
| Alejandro Flores | Backend, base de datos y operaciones | asfloresl@puce.edu.ec | [@AlejandroFloresLu](https://github.com/AlejandroFloresLu) |
| Gabriel Aguinaga | Diseño UX/UI e investigación de usuarios | gaaguinaga@puce.edu.ec | [@GAAGUINAGA](https://github.com/GAAGUINAGA) |

Contacto del equipo: semestre5grupal@gmail.com · Profesor tutor: Ing. Francisco Rodríguez, MsC (frodriguez@puce.edu.ec).

## Licencia

Distribuido bajo licencia **MIT**. Ver [`LICENSE`](LICENSE).

Proyecto académico de Emprendimiento Tecnológico; no es un producto oficial de la universidad.
