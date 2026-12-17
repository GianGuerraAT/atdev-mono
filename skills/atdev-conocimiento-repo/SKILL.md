---
name: atdev-conocimiento-repo
description: Guarda en ATDEV/repos/<REPO>/knowledge lo estable que se aprendió de un repositorio (cómo levantarlo, dependencias, pruebas, trampas) para reutilizarlo en otros proyectos. Úsala al terminar de trabajar con un repo o cuando se descubra cómo se levanta o qué usa.
---

# Guardar conocimiento de un repo

`<ATDEV>` = `C:\Users\gian.guerra\Desktop\Workspace\Proyectos\ATDEV`.

## 1. Elegir repos
Los repos que se tocaron o investigaron en la conversación. Si no es claro, pregunta cuáles.

## 2. Qué va y qué no
- **Sí:** hechos estables del repo, comprobados (ejecutados o leídos en el código).
- **No:** decisiones o contexto del proyecto (eso va en `memory.md` con `atdev-memoria`), suposiciones, secretos.
- Solo nombres de variables de entorno, nunca sus valores.

## 3. Archivos en `repos\<REPO>\knowledge\`
Crea los que falten y actualiza los existentes. Solo escribe los que tengan contenido real:

| Archivo | Contenido |
|---|---|
| `README.md` | Qué hace, stack, rol en el sistema, repos con los que se relaciona |
| `run.md` | Cómo levantarlo: versión de runtime, comandos, puertos, variables necesarias |
| `dependencies.md` | BD, Redis, colas, proveedores externos, servicios internos |
| `testing.md` | Qué pruebas existen, cómo correrlas, datos necesarios |
| `gotchas.md` | Trampas y errores conocidos con su solución |

Cada archivo empieza con: `Verificado: AAAA-MM-DD, commit <hash corto>` (`git -C <code> rev-parse --short HEAD`).

## 4. Actualizar sin duplicar
Lee lo existente antes de escribir. Corrige lo que quedó obsoleto, no acumules versiones contradictorias. Si algo no pudiste comprobar, márcalo `(sin verificar)`.

## 5. Reportar
Lista qué archivos de qué repos cambiaron, en una línea cada uno. Si el repo aún no figura en `repos.md`, completa su descripción y stack allí.
