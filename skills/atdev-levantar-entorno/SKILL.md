---
name: atdev-levantar-entorno
description: Levanta el entorno de un proyecto de ATDEV (repos, BD, Redis, Docker compose, seeds) usando env/ del proyecto, env/ de cada repo y su knowledge/run.md. Úsala cuando el usuario pida levantar, arrancar o preparar el entorno, o correr pruebas.
---

# Levantar el entorno de un proyecto

`<ATDEV>` = `C:\Users\gian.guerra\Desktop\Workspace\Proyectos\ATDEV`.

## 1. Reunir qué hay
Para el proyecto activo:
1. `projects\<PROYECTO>\env\` (compose, seeds, scripts del proyecto).
2. Por repo enlazado: `repos\<REPO>\env\`, `repos\<REPO>\knowledge\run.md` y `dependencies.md`.
3. Si falta `run.md`, inspecciona el `README`, `docker-compose*.yml` y `package.json` o equivalente de `code\`, y propón los comandos.

## 2. Verificar requisitos
- Docker disponible (`docker version`) y, si el repo lo pide, la versión de runtime.
- Archivos `.env`: si faltan, lista los **nombres** de variables requeridas (de `.env.example` o del compose). No inventes valores ni los copies de otros repos sin avisar. Pide al usuario que los complete.

## 3. Proponer el plan
Muestra la secuencia de comandos y qué levantará cada uno (contenedores, puertos). Para reutilizar el compose de un repo desde el del proyecto, usa `include:` en `projects\<PROYECTO>\env\docker-compose.yml`, apuntando a `..\..\..\repos\<REPO>\env\`.

Pide confirmación una vez antes de ejecutar algo que arranque contenedores o toque una BD.

## 4. Ejecutar y comprobar
- Levanta en orden: dependencias (BD, Redis), luego servicios.
- Comprueba salud: `docker compose ps`, puertos escuchando, un request simple si aplica.
- Para sembrar datos o correr pruebas usa lo que haya en `env\`. Nunca contra una BD que no sea local sin preguntar.

## 5. Dejar registro
- Lo aprendido y comprobado (comandos, puertos, orden) va a `atdev-conocimiento-repo`, no aquí.
- Los scripts o compose nuevos del proyecto se guardan en `projects\<PROYECTO>\env\`.

## Reglas
- No imprimas valores de `.env` ni secretos.
- Si algo falla, muestra el error completo y no repitas el mismo comando sin cambiar nada.
