# atdev

Raíz de trabajo. Un repo se clona una sola vez; los proyectos lo enlazan.

## Estructura
- `repos/<REPO>/code/`: clon del repo (ignorado por Git).
- `repos/<REPO>/knowledge/`: cómo levantarlo, dependencias, pruebas, trampas.
- `repos/<REPO>/env/`: docker-compose y seeds reutilizables del repo.
- `projects/<PROYECTO>/`: enlaces a repos, docs, memory.md y env del proyecto.
- `skills/`, `scripts/`: automatizaciones (pendientes).
- `repos.md`: índice maestro de repos.

## Reglas
- Antes de trabajar en un proyecto, lee su `AGENTS.md` y `memory.md`.
- Antes de tocar un repo, lee su `knowledge/`.
- Nunca guardes secretos; solo nombres de variables.
- Los datos derivados (sección `## Repos` de cada proyecto, columna `Proyectos` de `repos.md`) no se editan a mano: los regenera `atdev-sincronizar`.

## Skills
Entrada principal: `/atdev-proyecto` (iniciar, durante, cerrar). Un chat por proyecto, abierto en `projects/<PROYECTO>`.
Skills en `skills/` (nombres `atdev-*`), enlazadas a `~/.claude/skills/`, `.claude/skills/` y `.agents/skills/`.

## Lineamientos de trabajo
- **Commits:** en español y sin coautoría del agente de IA (sin líneas `Co-Authored-By`). Si lleva resumen, corto, directo y sin tecnicismos: que se entienda de una leída.
- **Respuestas:** contesta lo que se pregunta, de forma directa y corta. Sin detalles extensos ni tecnicismos. El usuario pedirá más detalle si lo necesita. Usa la skill `/i-have-adhd:i-have-adhd`.
- **No asumir nada:** si algo no queda claro o no tienes seguridad total, pregunta.
- **No ser proactivo:** haz solo lo que el usuario pidió o aceptó.
- **Alcance del código:** no refactorices, modifiques ni cambies código o comportamiento que no se haya pedido o que no esté en los cambios planeados. Si hace falta tocar algo ajeno al plan, pregunta primero.
