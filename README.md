# ATDEV

Espacio de trabajo organizado para desarrollar con varios repositorios y proyectos sin duplicar clones.

## Idea
- Cada repositorio se clona una sola vez en `repos/<REPO>/code/`.
- Cada proyecto enlaza los repos que usa desde `projects/<PROYECTO>/repos/`.
- El conocimiento de cada repo (cómo levantarlo, dependencias, pruebas) vive en `repos/<REPO>/knowledge/` y se comparte entre proyectos.
- Cada proyecto guarda su contexto en `memory.md`, para que cualquier agente de IA continúe el trabajo.

## Estructura
```
ATDEV/
├─ AGENTS.md / CLAUDE.md   contexto global (CLAUDE.md importa AGENTS.md)
├─ repos.md                índice maestro de repos
├─ repos/<REPO>/
│   ├─ code/               clon (ignorado por Git)
│   ├─ knowledge/          conocimiento estable del repo
│   └─ env/                docker-compose y seeds reutilizables
├─ projects/<PROYECTO>/
│   ├─ AGENTS.md / CLAUDE.md
│   ├─ memory.md           estado, decisiones y pendientes
│   ├─ repos/              enlaces (junctions) a ../../repos/<repo>
│   ├─ docs/specs/         requerimientos; solo los modifica el usuario
│   ├─ docs/ai/            planes y artefactos generados por la IA
│   └─ env/                compose, seeds y scripts del proyecto
├─ skills/                 skills compartidas, nombres `atdev-*`
└─ scripts/                automatizaciones (pendiente)
```

## Convenciones
- Carpetas de repos en MAYÚSCULAS (`repos/<REPO>/`); `code/` en minúsculas. Proyectos en MAYÚSCULAS con guiones.
- Nunca guardar secretos; solo nombres de variables.
- Los proyectos anteriores en la carpeta superior se migran aquí de forma gradual.

