---
name: atdev-router
description: Enruta una pregunta sobre un proyecto o repo de ATDEV: decide en qué proyecto y repositorio buscar, lee su contexto y conocimiento, y luego busca en el código. Úsala cuando el usuario pregunte cómo funciona algo, dónde está algo o qué repo hace qué.
---

# Enrutar una pregunta en ATDEV

`<ATDEV>` = `C:\Users\gian.guerra\Desktop\Workspace\Proyectos\ATDEV`. Solo lectura.

## 1. Decidir el proyecto
- Si el chat tiene un proyecto activo (o la carpeta de trabajo está en `<ATDEV>\projects\<PROYECTO>`), úsalo.
- Si no, busca el nombre de un proyecto o repo en la pregunta, comparándolo con `<ATDEV>\projects\` y `<ATDEV>\repos.md`.
- Si no hay coincidencia clara, pregunta al usuario. No adivines.

## 2. Decidir los repos
1. Lee `projects\<PROYECTO>\AGENTS.md` y `memory.md`.
2. Con `repos.md` y la lista de repos enlazados, elige los candidatos según la pregunta (nombre, stack, descripción).
3. Si la pregunta es transversal, empieza por el `knowledge\README.md` de cada repo para descartar.

## 3. Leer el conocimiento antes del código
Lee `repos\<REPO>\knowledge\` de los candidatos. Si ya responde la pregunta, contesta sin abrir código y di en qué archivo se apoya, y la fecha/commit de "Verificado" si existe.

## 4. Buscar en el código
En `repos\<REPO>\code`:
- Si existe `repos\<REPO>\.codegraph\` (el índice vive fuera de `code\`), usa CodeGraph primero, pasando `projectPath` = `<ATDEV>\repos\<REPO>\code` (nunca el enlace del proyecto): `codegraph explore "<símbolos o pregunta>"`.
- Si no, Grep/Glob y lectura de los archivos clave.

## 5. Responder
- Indica proyecto y repo(s) consultados, y las rutas relevantes con número de línea.
- Si descubres algo estable que `knowledge\` no tenía, sugiere guardarlo con `atdev-conocimiento-repo`. No lo escribas aquí.
- Si `code\` no existe para un repo candidato, avísalo y ofrece `atdev-clonar-repo`.

## Reglas
- No modifiques archivos. No escribas en `docs\specs\`.
- No imprimas valores de `.env` ni secretos.
