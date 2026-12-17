---
name: atdev-plan
description: Genera un plan de implementación o diseño para un proyecto de ATDEV y lo guarda en docs/ai/planes del proyecto con nombre y fecha consistentes. Úsala cuando el usuario pida un plan, diseño, propuesta o estrategia antes de implementar.
---

# Crear un plan del proyecto

`<ATDEV>` = `C:\Users\gian.guerra\Desktop\Workspace\Proyectos\ATDEV`.

## 1. Contexto
Proyecto activo del chat. Antes de planear, lee `memory.md`, lo relevante de `docs\specs\` (solo lectura) y el `knowledge\` de los repos afectados. Si hace falta código, usa `atdev-router`.

## 2. Redactar
Sigue el formato de la sección siguiente. Basa el plan en lo que leíste; no inventes requerimientos. Lo que no esté claro va en `Preguntas abiertas`.

## 3. Guardar
Ruta: `<ATDEV>\projects\<PROYECTO>\docs\ai\planes\AAAA-MM-DD-<slug>.md` (`<slug>` en minúsculas y con guiones). Crea `planes\` si no existe. Nunca escribas en `docs\specs\`. Si el archivo existe, crea otro con sufijo `-2` en lugar de sobrescribir.

## 4. Enlazar
Convierte los pasos del plan en tareas de `TODO.md`: sección `1. Tareas principales`, bajo un subtítulo `### <título del plan>` con enlace al plan, IDs `T-NNN` consecutivos. Las tareas de commit, PR, pase a producción o consultas a un área van a sus secciones. Si `TODO.md` no existe, créalo con la plantilla de `atdev-proyecto`. Registra el plan en `Próximo paso` de `memory.md` con `atdev-memoria`. Dile al usuario la ruta del plan y cuántas tareas agregaste.

## Formato del plan (PROVISIONAL, el usuario lo definirá luego)
Mientras no exista el formato definitivo, usa:

```markdown
# Plan: <título>

Fecha: AAAA-MM-DD · Proyecto: <PROYECTO> · Estado: borrador

## Objetivo
## Repos afectados
## Pasos
## Riesgos
## Verificación
## Preguntas abiertas
```

Cuando el usuario defina el formato final, reemplaza esta sección.
