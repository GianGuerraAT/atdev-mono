---
name: atdev-requerimientos
description: Registra los requerimientos de un proyecto de ATDEV en docs/specs (requerimientos.md) y genera los criterios de aceptación en formato Gherkin (criterios-aceptacion.md), sin tocar los originales. Úsala cuando el usuario adjunte o pegue requerimientos, o cuando docs/specs tenga requerimientos sin criterios de aceptación.
---

# Requerimientos y criterios de aceptación (Gherkin)

`<ATDEV>` = `C:\Users\gian.guerra\Desktop\Workspace\Proyectos\ATDEV`.

`docs\specs\` es del usuario. Esta skill es la **única excepción**, y solo **crea archivos nuevos**. Nunca modifica, mueve ni borra nada existente, **a menos que el usuario lo indique expresamente** en ese momento.

## 1. Origen de los requerimientos
Proyecto activo del chat (en MAYÚSCULAS). Identifica de dónde vienen:
- **Texto pegado en el chat**: úsalo tal cual.
- **Documento adjunto** (`.docx`, `.pdf`, `.xlsx`, `.md`): léelo. Si el usuario lo adjuntó fuera de `docs\specs\`, pregunta si quiere que lo copies allí. Si ya está en `docs\specs\`, déjalo donde está.
- **Ya hay documentos en `docs\specs\`** sin criterios: léelos (solo lectura).

Si no queda claro cuál es la fuente, pregunta.

## 2. `requerimientos.md` (el del negocio)
Siempre se llama `requerimientos.md`, sin importar cómo se llame el archivo adjunto o de dónde venga (texto pegado, `.md`, `.docx`, etc.). Ruta: `docs\specs\requerimientos.md`. Si el adjunto es un `.md`, cópialo tal cual con ese nombre; el original no se toca.
- Transcribe fiel, sin interpretar ni resumir. Solo estructura mínima (títulos, listas) y asigna ID a cada requerimiento si no lo tiene: `RF-001` (funcional), `RNF-001` (no funcional).
- Primera línea: `Origen: <texto pegado | nombre del documento> · Fecha: AAAA-MM-DD`.
- Si el original ya está en `specs\` con otro nombre, crea igualmente `requerimientos.md` con su contenido y deja el original intacto.

## 3. `criterios-aceptacion.md` (Gherkin)
Ruta: `docs\specs\criterios-aceptacion.md`. Si el requerimiento ya traía casos de uso o criterios con otro formato, conviértelos igualmente a este documento.

Estructura:
````markdown
# Criterios de aceptación: <PROYECTO>

Fuente: <archivo(s) de docs/specs> · Generado: AAAA-MM-DD · Estado: borrador para revisión

## RF-001 <título del requerimiento>

```gherkin
# language: es
Característica: <título>
  Como <rol>
  Quiero <objetivo>
  Para <beneficio>

  Antecedentes:
    Dado que <contexto común>

  Escenario: <camino feliz>
    Dado <contexto>
    Cuando <acción>
    Entonces <resultado observable>

  Escenario: <caso de error o borde>
    ...
```

## Trazabilidad
| Requerimiento | Escenarios |
|---|---|
````

Reglas de redacción:
- Por cada requerimiento: camino feliz, validaciones y errores, casos borde y permisos si aplican. Usa `Esquema del escenario` con `Ejemplos` para reglas con varios datos.
- Resultados verificables, sin ambigüedad (valores, estados, mensajes).
- **No inventes reglas de negocio.** Lo que el requerimiento no define va como `# supuesto: ...` dentro del escenario y se lista en `## Preguntas abiertas` al final.
- Mantén el ID del requerimiento en cada sección, para trazabilidad.

## 4. No sobrescribir
Si `requerimientos.md` o `criterios-aceptacion.md` ya existen, no los pises: agrega al nuevo el sufijo `-2` (o pregunta si prefieres actualizar el existente, y hazlo solo si el usuario lo confirma).

## 5. Después
1. Las `Preguntas abiertas` se agregan a `TODO.md`, sección `3. Consultas y bloqueos`, con a quién consultar.
2. Agrega en `TODO.md` la tarea `Revisar y aprobar criterios de aceptación` (sección `1. Tareas principales`).
3. Anota en `memory.md` (vía `atdev-memoria`) qué documentos de requerimientos hay.
4. Ofrece crear el plan con `atdev-plan` a partir de los criterios.

Reporta: archivos creados, cantidad de requerimientos y escenarios, y las preguntas abiertas.
