---
name: atdev-cerrar-proyecto
description: Cierra y archiva un proyecto terminado de ATDEV: guarda memoria y conocimiento, revisa cambios sin subir en sus repos, desenlaza los repos y mueve el proyecto a archive. Úsala cuando el usuario diga que un proyecto terminó o pida archivarlo.
---

# Cerrar y archivar un proyecto

`<ATDEV>` = `C:\Users\gian.guerra\Desktop\Workspace\Proyectos\ATDEV`.

## 1. Ubicar
Proyecto activo o el indicado, en MAYÚSCULAS. Debe existir en `<ATDEV>\projects\`.

## 2. Guardar lo aprendido
1. **`atdev-conocimiento-repo`** para los repos del proyecto.
2. **`atdev-memoria`** para dejar `memory.md` final.

## 3. Revisar riesgos (solo local, sin `fetch`)
Por cada repo enlazado, en `repos\<REPO>\code`:
- `git status --short`: cambios sin confirmar.
- `git log @{u}..HEAD --oneline` y `git stash list`: commits sin subir y stashes.
- Tareas abiertas en `TODO.md` y pendientes en `memory.md`. Si quedan abiertas, inclúyelas en el resumen.

Muestra un resumen. Si hay cambios sin confirmar o commits sin subir, **avísalo y pregunta si seguir**. Archivar no borra los repos, pero el usuario debe saberlo.

## 4. Confirmar
Pide confirmación explícita, indicando qué pasará:
- Se quitarán los enlaces de `projects\<PROYECTO>\repos\` (los repos en `repos\` quedan intactos).
- El proyecto se moverá a `<ATDEV>\archive\<PROYECTO>-AAAA-MM-DD\`.

## 5. Ejecutar
1. Por cada entrada de `projects\<PROYECTO>\repos\`: verifica que sea Junction (`(Get-Item <ruta>).LinkType -eq 'Junction'`) y elimínala con `Remove-Item <ruta>` **sin `-Recurse`**. Si no es Junction, no la toques y avisa.
2. Crea `<ATDEV>\archive\` si falta y mueve la carpeta del proyecto.
3. En `<ATDEV>\repos.md`, quita el proyecto de la columna `Proyectos` de cada repo.

## 6. Reportar
Qué se archivó y dónde, qué repos quedaron sin ningún proyecto, y si alguno tenía trabajo sin subir.

## Reglas
- Nunca borres `repos\<REPO>\` ni sus `code\`.
- No uses `-Recurse` ni `rm -r` sobre enlaces.
