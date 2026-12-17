---
name: atdev-agregar-repo
description: Agrega un repositorio a un proyecto existente de ATDEV: lo clona con atdev-clonar-repo si hace falta, lo enlaza al proyecto y actualiza AGENTS.md, memory.md y repos.md. Úsala cuando el usuario quiera sumar un repo a un proyecto.
---

# Agregar un repo a un proyecto

`<ATDEV>` = `C:\Users\gian.guerra\Desktop\Workspace\Proyectos\ATDEV`.

## 1. Datos
- **Proyecto**: el activo del chat, o pregúntalo. Convierte a MAYÚSCULAS. Si `<ATDEV>\projects\<PROYECTO>` no existe, ofrece crearlo con `atdev-proyecto`.
- **Repo**: URL. `<REPO>` = último tramo sin `.git`, en MAYÚSCULAS. Si el usuario solo dio el nombre y ya existe `<ATDEV>\repos\<REPO>`, no hace falta URL.

## 2. Clonar si hace falta
- Si `<ATDEV>\repos\<REPO>\code\.git` existe: dilo y sigue al enlace.
- Si no, ejecuta **`atdev-clonar-repo`** con la URL. Si falla, detente y deja el repo como pendiente en `TODO.md` (sección `5. Otras tareas`).

## 3. Enlazar
Solo si `<ATDEV>\repos\<REPO>` existe y no hay nada en la ruta destino:
```powershell
New-Item -ItemType Junction -Path "<ATDEV>\projects\<PROYECTO>\repos\<REPO>" -Target "<ATDEV>\repos\<REPO>"
```
El enlace va a la carpeta del repo, no a `code`, para ver código y conocimiento juntos.

## 4. Actualizar documentos
Ejecuta **`atdev-sincronizar`** para el proyecto: regenera la sección `## Repos` del `AGENTS.md` y la columna `Proyectos` de `repos.md`. No escribas a mano en esos sitios ni anotes el enlace en `memory.md` (el estado lo actualiza `atdev-memoria`).

## 5. Reportar
Ruta del clon, enlace creado y si el repo ya tenía `knowledge\` con contenido (en ese caso, léelo y resúmelo en una línea).

