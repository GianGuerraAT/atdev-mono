---
name: atdev-retomar
description: Al abrir un chat de un proyecto de ATDEV, lee su memory.md y el conocimiento de sus repos y resume dónde quedó el trabajo y cuál es el próximo paso. Úsala al iniciar o continuar un proyecto.
---

# Retomar un proyecto

`<ATDEV>` = `C:\Users\gian.guerra\Desktop\Workspace\Proyectos\ATDEV`. Solo lectura.

## 1. Ubicar el proyecto
Argumento, proyecto activo del chat, o carpeta de trabajo en `<ATDEV>\projects\<PROYECTO>`. Si no existe o no es claro, lista `<ATDEV>\projects\` y pregunta.

## 2. Leer
1. `projects\<PROYECTO>\AGENTS.md`, `memory.md` y `TODO.md`.
2. Por cada repo enlazado en `projects\<PROYECTO>\repos\`: sus archivos de `repos\<REPO>\knowledge\` (empieza por `README.md` y `run.md`).
3. Los títulos de `docs\specs\` y `docs\ai\` para saber qué documentos hay. No los leas completos salvo que hagan falta.

## 3. Estado local de los repos
Por cada repo, sin red (no hagas `fetch`):
`git -C <code> branch --show-current` y `git -C <code> status --short`.
Marca los que tengan cambios sin confirmar. Si el commit actual difiere del `Verificado` de su `knowledge\`, avisa que ese conocimiento puede estar desactualizado.

## 4. Resumir
Responde corto, con este formato:
- **Proyecto** y repos enlazados (rama y si tienen cambios).
- **Dónde quedamos** (de `memory.md`).
- **Decisiones vigentes** y **tareas abiertas** de `TODO.md` (cuántas por sección, cuáles en curso o bloqueadas).
- **Próximo paso**.
- **Alertas**: repos sin `code`, enlaces rotos, conocimiento desactualizado o ausente.

Termina preguntando por dónde quiere continuar el usuario.
