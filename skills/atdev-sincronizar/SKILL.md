---
name: atdev-sincronizar
description: Alinea los documentos de ATDEV entre sí (repos.md, AGENTS.md y memory.md del proyecto, TODO.md, knowledge de los repos) regenerando lo derivado y avisando de lo que no coincide. Úsala al iniciar y cerrar una sesión, tras agregar un repo, o cuando el usuario pida sincronizar o alinear.
---

# Sincronizar documentos de ATDEV

`<ATDEV>` = `C:\Users\gian.guerra\Desktop\Workspace\Proyectos\ATDEV`.

Alcance: el proyecto activo (y los repos que enlaza). Si el usuario pide "todo", recorre `<ATDEV>\projects\*` y `<ATDEV>\repos\*`.

## Principio: una sola fuente por dato
| Dato | Fuente (se escribe a mano) | Derivados (se regeneran, no se editan) |
|---|---|---|
| Repos de un proyecto | Enlaces (junctions) en `projects\<P>\repos\` | Sección `## Repos` de `projects\<P>\AGENTS.md` (entre marcas `atdev:repos`) y columna `Proyectos` de `repos.md` |
| Existencia de un repo | Carpeta `repos\<REPO>\` | Fila en `repos.md` |
| Tareas | `TODO.md` | `Pendientes` y `Próximo paso` de `memory.md` solo las citan por ID |
| Estado y decisiones | `memory.md` | n/a |
| Cómo se levanta un repo | `repos\<REPO>\knowledge\` | n/a |

## Qué hace sola (derivado, sin riesgo)
1. **`## Repos` del `AGENTS.md`**: regenera el contenido entre `<!-- atdev:repos -->` y `<!-- /atdev:repos -->` con una línea por enlace válido: `- <REPO>: antes de tocarlo, lee repos/<REPO>/knowledge/`. Si faltan las marcas, añádelas alrededor de la sección sin perder lo que haya.
2. **Columna `Proyectos` de `repos.md`**: recalcúlala desde los enlaces de todos los proyectos (lista separada por comas, vacía si ninguno).
3. **Filas de `repos.md`**: si existe `repos\<REPO>\` sin fila, agrégala con descripción y stack `(pendiente)`.

## Qué revisa y propone (pregunta antes de cambiar)
4. **Fila sin carpeta** en `repos.md`, o enlace roto (destino inexistente): repórtalo y ofrece repararlo con `atdev-agregar-repo`.
5. **Descripción o stack `(pendiente)`**: propón el texto tomado del `README.md` y `package.json` (o equivalente) de `code\`, citando de dónde sale. Escríbelo solo si el usuario acepta.
6. **`TODO.md` vs `memory.md`**:
   - Los IDs citados en `Próximo paso` existen en `TODO.md` y no están en `Completadas`.
   - IDs únicos y consecutivos; sin tarea hecha `[x]` fuera de `Completadas`.
   - `Pendientes` de `memory.md` solo remite a `TODO.md`.
   - Contenido de `memory.md` fuera de sus secciones (`Contexto`, `Estado actual`, `Decisiones tomadas`, `Pendientes`, `Próximo paso`): proponer dónde colocarlo.
7. **`knowledge\` de cada repo**: compara el `Verificado: ... commit <hash>` con `git -C <code> rev-parse --short HEAD`. Si difieren, avisa que puede estar desactualizado. Sin `fetch`.
8. **`docs\specs\`** con documentos y sin `criterios-aceptacion.md`: ofrece `atdev-requerimientos`.
9. **`CLAUDE.md`** que no sea solo `@AGENTS.md`: avisa; no lo cambies sin preguntar.

## Reglas
- Nunca toques `docs\specs\`.
- Solo escribe lo derivado (puntos 1 a 3) sin preguntar. El resto, con confirmación.
- No inventes: descripciones y datos solo desde lo que dicen los archivos.
- Sin red (no hagas `fetch`) y sin secretos.

## Reporte
Una línea por cosa: `✔ alineado`, `↻ regenerado`, o `⚠ requiere decisión`, con ruta y qué hacer. Si todo está alineado, dilo en una línea.
