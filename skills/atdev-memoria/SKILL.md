---
name: atdev-memoria
description: Actualiza el memory.md de un proyecto de ATDEV con el estado, decisiones, pendientes y próximo paso de la sesión, para que otro chat o agente pueda continuar. Úsala al cerrar una sesión, tras una decisión importante o cuando el usuario diga "guarda el contexto".
---

# Actualizar memory.md del proyecto

`<ATDEV>` = `C:\Users\gian.guerra\Desktop\Workspace\Proyectos\ATDEV`.

## 1. Ubicar
Proyecto activo del chat, o el de `<ATDEV>\projects\<PROYECTO>` según la carpeta de trabajo. Si no está claro, pregunta. Lee `projects\<PROYECTO>\memory.md` completo.

## 2. Revisar la conversación
Extrae solo lo que un agente nuevo necesitaría:
- Qué se hizo y en qué estado quedó.
- Decisiones tomadas, con el motivo.
- Pendientes nuevos, y los que ya se resolvieron.
- Próximo paso concreto.
- Archivos importantes creados (por ejemplo, planes en `docs\ai\`).

## 3. Actualizar
Edita el archivo (no lo reescribas desde cero) manteniendo estas secciones: `Contexto`, `Estado actual`, `Decisiones tomadas`, `Pendientes`, `Próximo paso`.
- `Última actualización`: fecha de hoy.
- `Decisiones tomadas`: agrega con fecha, `AAAA-MM-DD: decisión. Motivo.` No borres las anteriores.
- `Pendientes`: deja solo la referencia a `TODO.md` (fuente única de tareas); no dupliques tareas aquí.
- `Estado actual` y `Próximo paso`: reemplázalos con lo vigente.
- Breve: que se pueda leer en un minuto. Resume si crece demasiado.

## 4. Sincronizar TODO.md
Lee `projects\<PROYECTO>\TODO.md` y ponlo al día con la sesión: marca las hechas `[x]` y muévelas a `Completadas` con fecha; agrega las tareas nuevas en su sección; marca `[!]` las bloqueadas con el motivo; actualiza `Última actualización`. En `Próximo paso` de `memory.md` cita los IDs de `TODO.md` (por ejemplo `T-004`). Si `TODO.md` no existe, créalo con la plantilla de `atdev-proyecto`.

## 5. Separar lo que no va aquí
Los hechos estables de un repo (cómo levantarlo, dependencias, pruebas, trampas) no van en `memory.md`: llévalos a `atdev-conocimiento-repo`.

## 6. Reportar
Di en 2 o 3 líneas qué cambió. Sin secretos ni valores de variables de entorno.
