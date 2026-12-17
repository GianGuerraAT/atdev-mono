---
name: atdev-auditar
description: Revisa la salud de ATDEV en modo solo lectura: enlaces rotos, repos sin conocimiento, proyectos sin memory.md, repos.md desactualizado y skills mal registradas. Úsala para un chequeo general o cuando algo parezca inconsistente.
---

# Auditar ATDEV

`<ATDEV>` = `C:\Users\gian.guerra\Desktop\Workspace\Proyectos\ATDEV`. **Solo lectura: no corrijas nada** salvo que el usuario lo pida después.

## Chequeos

**Repos** (`<ATDEV>\repos\*`)
- Tiene `code\.git`, `knowledge\` y `env\`.
- `knowledge\` tiene contenido real (no solo `.gitkeep`) y cada archivo tiene la línea `Verificado:`.
- Nombre de carpeta en MAYÚSCULAS.
- Aparece en `repos.md`.

**Proyectos** (`<ATDEV>\projects\*`)
- Nombre en MAYÚSCULAS.
- Existen `AGENTS.md`, `memory.md`, `TODO.md`, `docs\specs`, `docs\ai`, `env`, `repos`.
- `docs\specs\` con documentos pero sin `criterios-aceptacion.md` (aviso).
- `TODO.md` con tareas abiertas y `Última actualización` de más de 30 días (aviso).
- `CLAUDE.md` contiene solo `@AGENTS.md`.
- Cada entrada de `repos\` es un Junction cuyo destino existe (`LinkType` y `Target`).
- `memory.md` con `Última actualización` de hace más de 30 días.

**Índice**
- Cada fila de `repos.md` corresponde a una carpeta en `repos\`, y los proyectos que lista existen y enlazan ese repo.

**Skills**
- Cada carpeta de `<ATDEV>\skills\atdev-*` tiene `SKILL.md` con `name` igual al nombre de la carpeta.
- Cada una tiene su Junction en `$HOME\.claude\skills\`.

## Reporte
Tabla con severidad (Rompe, Falta, Aviso), qué es y dónde. Cierra con el número total por severidad y, si hay algo, ofrece corregir lo que sea seguro (por ejemplo, crear enlaces faltantes). Sin hallazgos: dilo en una línea.
