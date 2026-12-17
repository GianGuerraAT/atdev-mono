---
name: atdev-proyecto
description: Skill única de entrada de ATDEV para trabajar un proyecto en su chat dedicado. Detecta si el proyecto es nuevo o existente, lo crea o completa (estructura, repos, enlaces), retoma el contexto, enruta el trabajo a las demás skills y cierra la sesión o el proyecto. Úsala al abrir un chat de proyecto, al crear un proyecto, con "cerrar sesión", "terminar proyecto" o "ayuda".
---

# atdev-proyecto

`<ATDEV>` = `C:\Users\gian.guerra\Desktop\Workspace\Proyectos\ATDEV`.
Un chat = un proyecto. Esta skill decide qué otras skills ejecutar, para que el usuario no tenga que recordarlas.

## Detectar el modo

| El usuario escribe | Modo |
|---|---|
| `<PROYECTO>` (con o sin URLs de repos), o es el primer mensaje del chat | **Inicio** |
| `cerrar`, `cerrar sesión`, `guardar`, "terminamos por hoy" | **Cerrar sesión** |
| `terminar`, `terminar proyecto`, `archivar` | **Cerrar proyecto** |
| `ayuda` | **Ayuda** |
| Cualquier otra cosa durante el trabajo | **Durante** |

---

## Inicio: detectar, crear o completar, retomar

### 1. Datos
- **Proyecto**: el argumento, o el de la carpeta de trabajo si está en `<ATDEV>\projects\<PROYECTO>`. Si no hay ninguno, lista `<ATDEV>\projects\` y pregunta. `<PROYECTO>` = MAYÚSCULAS, espacios a guiones, sin acentos ni caracteres no válidos en rutas.
- **Repos** (opcional): URLs que dé el usuario. `<REPO>` = último tramo de la URL sin `.git`, en MAYÚSCULAS.

### 2. Diagnosticar
Revisa `<ATDEV>\projects\<PROYECTO>` y clasifica:
- **No existe** → proyecto nuevo.
- **Existe** → proyecto existente: valida cada ítem de la lista y anota ✔ o ✘:

| Ítem | Esperado |
|---|---|
| Carpetas | `repos\`, `docs\specs\`, `docs\ai\`, `env\` |
| `AGENTS.md` | existe |
| `CLAUDE.md` | contiene solo `@AGENTS.md` |
| `memory.md` | existe |
| `TODO.md` | existe (si falta, créalo con la plantilla) |
| `docs\specs\` | si tiene documentos pero no `criterios-aceptacion.md`, solo aviso: ofrece `atdev-requerimientos` |
| Enlaces en `repos\` | cada uno es Junction y su destino existe |
| Repos | por cada enlace, `<ATDEV>\repos\<REPO>\code\.git` existe |
| Conocimiento | `repos\<REPO>\knowledge\` tiene contenido (solo aviso) |

Muestra el diagnóstico en pocas líneas, sin pedir permiso para leer.

### 3. Crear o completar
Solo lo que falte. **Nunca sobrescribas** `AGENTS.md`, `memory.md` ni nada existente. Si algo existente se ve raro (por ejemplo, `CLAUDE.md` con otro contenido), avísalo y pregunta antes de tocarlo.

Carpetas con `.gitkeep`: `repos\`, `docs\specs\`, `docs\ai\`, `env\`. `CLAUDE.md` contiene solo `@AGENTS.md`. Crea también `memory.md` y `TODO.md`.

Plantilla de `AGENTS.md` (reemplaza `<PROYECTO>`):
````markdown
# <PROYECTO>

## Resumen
(Pendiente: objetivo del proyecto.)

## Repos
<!-- atdev:repos -->
(Se generan solos a partir de los enlaces en `repos/`; no editar a mano.)
<!-- /atdev:repos -->

## Reglas
- Lee `memory.md` y `TODO.md` al empezar; actualízalos durante el trabajo y al terminar.
- Toda tarea nueva (la que pide el usuario o la que detectes que hay que hacer: commits, PRs, correos a un área, pase a producción) va a `TODO.md` en su sección, en el momento.
- `docs/specs/`: solo lo modifica el usuario. La única excepción es la skill `atdev-requerimientos`, que crea archivos nuevos. Nada existente se modifica ni se borra a menos que el usuario lo indique expresamente.
- `docs/ai/`: aquí van planes, artefactos y documentos que generes.
- `env/`: compose, seeds y scripts para levantar y probar.

## Flujo con skills
- Al iniciar el chat: `/atdev-proyecto` (retoma el contexto).
- Durante: pide lo que necesites; `atdev-proyecto` elige la skill.
- Al terminar la sesión: `/atdev-proyecto cerrar`.
- Al terminar el proyecto: `/atdev-proyecto terminar`.
````

Plantilla de `memory.md` (fecha de hoy):
````markdown
# Memoria: <PROYECTO>

Última actualización: <AAAA-MM-DD>

## Contexto
Proyecto nuevo, aún sin iniciar.

## Estado actual
Estructura creada.

## Decisiones tomadas
-

## Pendientes
Ver `TODO.md` (fuente única de tareas).

## Próximo paso
-
````

Plantilla de `TODO.md` (fuente única de tareas; reemplaza `<PROYECTO>` y la fecha):
````markdown
# TODO: <PROYECTO>

Última actualización: <AAAA-MM-DD>

Leyenda: `[ ]` pendiente · `[~]` en curso · `[x]` hecha · `[!]` bloqueada (con motivo).
IDs consecutivos `T-001`, `T-002`... que no se reutilizan.

## 1. Tareas principales
(Salen de los planes y requerimientos. Un subtítulo por plan: `### <plan>` con enlace a `docs/ai/planes/...`.)

## 2. Entrega y revisión
(Commits, PRs, revisiones de código, pruebas finales.)

## 3. Consultas y bloqueos
(Preguntas a áreas o personas, correos por enviar, dependencias externas. Indica a quién y para qué.)

## 4. Pase a producción
(Checklist de despliegue, accesos, rollback.)

## 5. Otras tareas
(Tareas sueltas que no encajan arriba.)

## Completadas
(Al terminar una tarea, muévela aquí con fecha: `- [x] T-001 ... (AAAA-MM-DD)`.)
````

### 4. Repos
- Por cada URL dada que aún no esté enlazada: ejecuta **`atdev-agregar-repo`** (clona con `atdev-clonar-repo`, enlaza y actualiza `AGENTS.md`, `memory.md` y `repos.md`). Si un repo falla, sigue con los demás; queda pendiente en `TODO.md` (sección `5. Otras tareas`).
- Enlaces rotos o repos sin `code\` detectados en el diagnóstico: ofrece repararlos con la misma skill. No lo hagas sin avisar.
- Proyecto nuevo y sin repos dados: pregunta si hay repos que agregar ahora o más tarde.

### 5. Sincronizar
Ejecuta **`atdev-sincronizar`** para el proyecto. Alinea `AGENTS.md`, `repos.md`, `TODO.md` y `memory.md`, y reporta lo que requiera decisión.

### 6. Retomar
Ejecuta **`atdev-retomar`**. Si el proyecto es nuevo, basta con confirmar la estructura creada, los repos enlazados y lo pendiente. Termina diciendo que el proyecto activo del chat es `<PROYECTO>`.

---

## Durante
Usa el proyecto activo. Elige la skill según lo que pida el usuario, sin que la nombre:

| Cuando el usuario... | Ejecuta |
|---|---|
| Pregunta algo del proyecto o de un repo, o pide buscar en el código | `atdev-router` |
| Pide un plan o diseño de implementación | `atdev-plan` |
| Quiere levantar el proyecto, la BD, Docker o correr pruebas | `atdev-levantar-entorno` |
| Menciona un repo nuevo para el proyecto | `atdev-agregar-repo` |
| Se descubre algo estable de un repo (cómo levantarlo, dependencias, trampas) | `atdev-conocimiento-repo` (propónlo al terminar ese tramo) |
| Adjunta o pega requerimientos, o hay requerimientos en `docs\specs\` sin criterios | `atdev-requerimientos` |
| Se toma una decisión | Anótala; se guarda con `atdev-memoria` al cerrar |
| Hay una tarea nueva (la pide el usuario o tú detectas que hace falta) | Agrégala a `TODO.md` en su sección **en ese momento**, sin esperar al cierre |
| Pide sincronizar o alinear documentos | `atdev-sincronizar` |
| Pide revisar la salud de ATDEV | `atdev-auditar` |

Reglas permanentes:
- No escribas en `docs\specs\` (solo `atdev-requerimientos` crea archivos nuevos allí; modificar o borrar lo existente requiere que el usuario lo indique expresamente). Lo generado va en `docs\ai\`.
- Antes de tocar un repo, lee su `knowledge\`.
- Sin `git fetch`, `pull` ni `push` que pidan passphrase: da el comando al usuario, un paso a la vez.

## Cerrar sesión
1. **`atdev-conocimiento-repo`** para los repos tocados en la sesión.
2. **`atdev-memoria`** para el proyecto (actualiza `memory.md` y `TODO.md`).
3. **`atdev-sincronizar`** para alinear lo derivado y avisar de lo que no coincide.
3. Resume en pocas líneas qué se guardó y cuál es el próximo paso.

## Cerrar proyecto
Ejecuta **`atdev-cerrar-proyecto`** (ya incluye el cierre de sesión).

## Ayuda
Muestra esta tabla:

| Qué quieres | Escribe |
|---|---|
| Crear, completar o retomar un proyecto | `/atdev-proyecto <PROYECTO> [URLs]` |
| Guardar y cerrar la sesión | `/atdev-proyecto cerrar` |
| Archivar un proyecto terminado | `/atdev-proyecto terminar` |
| Todo lo demás | Pídelo en lenguaje normal: la skill elige |

Skills internas: `atdev-sincronizar`, `atdev-requerimientos`, `atdev-agregar-repo`, `atdev-clonar-repo`, `atdev-retomar`, `atdev-router`, `atdev-plan`, `atdev-levantar-entorno`, `atdev-conocimiento-repo`, `atdev-memoria`, `atdev-cerrar-proyecto`, `atdev-auditar`.

## Reglas
- Nunca guardes secretos ni valores de variables de entorno.
- Nunca borres ni muevas carpetas existentes.
- Para quitar un enlace usa `Remove-Item <enlace>` sin `-Recurse`.
