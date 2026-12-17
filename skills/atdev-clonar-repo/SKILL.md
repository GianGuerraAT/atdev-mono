---
name: atdev-clonar-repo
description: Clona un repositorio nuevo en ATDEV/repos/<REPO>/code usando la clave SSH correcta según la cuenta y organización de la URL (GitHub empresarial, GitHub free o GitLab). Úsala cuando el usuario pida clonar, traer o agregar un repositorio.
---

# Clonar un repositorio en ATDEV

## 1. Pedir y normalizar la URL
Si el usuario no dio la URL, pídela. Extrae `host`, `owner` (organización o usuario) y `repo` (sin `.git`) de cualquiera de estos formatos:
- `git@github.com:owner/repo.git`
- `https://github.com/owner/repo(.git)`
- `ssh://git@host/owner/repo.git`

Si no puedes obtener `host` u `owner`, pregúntaselo. No adivines.

## 2. Validar si ya está clonado (antes de todo lo demás)
Destino: `C:\Users\gian.guerra\Desktop\Workspace\Proyectos\ATDEV\repos\<REPO>\code` (`<REPO>` = nombre del repo en MAYÚSCULAS; `code` va en minúsculas).

Si `code\.git` existe, **avisa al instante y detente**:
- Indica la ruta, la rama actual y el remoto (`git -C <code> remote get-url origin`).
- Si el remoto no coincide con la URL pedida (otro owner o host), avísalo: puede ser otro repo con el mismo nombre.
- Ofrece `git fetch` si el usuario quiere actualizarlo. No clones encima.

Si existe `repos\<REPO>\` pero no `code\`, continúa y reutiliza esa carpeta.

## 3. Identificar la cuenta
Solo valen los nombres exactos de la tabla, no uses patrones como `at-*`.

| Host | Owner (exacto) | Cuenta | Clave en `C:\Users\gian.guerra\.ssh\` | Huella |
|---|---|---|---|---|
| github.com | `at-digital-products`, `at-customer-channel`, `at-platform-engineering`, `at-governance-risk` | GitHub empresarial | `id_ed25519_empresa` (`Lenovo_Lap_AT_empresa`) | `SHA256:9X7OB616qJbEuI7P6CNH4z3jKv0I/IwO1Qgl3efHNEc` |
| github.com | usuario de la cuenta free (sin organizaciones) | GitHub free | `id_ed25519_at_personal` (`at_personal - laptop empresa`) | `SHA256:6TRUmY6/7M/3sGe27nbsrcHa1H4Ls290kfjNrdZcgAc` |
| gitlab.com | cualquiera | GitLab (legacy) | Ver sección GitLab | n/a |

Reglas:
- Owner de github.com que no está en la tabla (incluso si empieza por `at-`): pregunta si es la cuenta free o una organización de la empresa. No asumas.
- Todo repositorio nuevo debe crearse en la GitHub empresarial. Si piden clonar uno de la cuenta free o de GitLab, clónalo, pero recuérdalo.
- Antes de clonar con clave explícita, verifica que la huella de su `.pub` coincide con la de la tabla (`ssh-keygen -lf <clave>.pub`). Si no coincide, detente y avisa.

## 4. Clonar sin que se cuelgue (GitHub)
Usa la clave explícita, sin depender del `config`, y `BatchMode` para que falle en vez de esperar un passphrase:

```powershell
$env:GIT_SSH_COMMAND = 'ssh -i C:/Users/gian.guerra/.ssh/<clave> -o IdentitiesOnly=yes -o BatchMode=yes'
git clone git@github.com:<owner>/<repo>.git "<destino>\code"
```

Usa siempre la forma SSH (`git@host:owner/repo.git`), aunque el usuario haya pegado una URL https.

## 5. GitLab: probar en orden
1. Clonar sin clave explícita, con la URL tal cual, sin pedir credenciales:
   `$env:GIT_TERMINAL_PROMPT = 0; git clone <url> "<destino>\code"`
2. Si falla, clonar con `id_ed25519_gitlab` (huella `SHA256:K/x1Mz5SK2AI2NxY+T5/aqN1ncrH1k9Ut8Edrgc28P0`) como en la sección 4, con la URL SSH de gitlab.com. Si el puerto 22 falla, usar el alias `gitlab` de `~/.ssh/config` (altssh.gitlab.com:443).
3. Si también falla, **pregunta al usuario** cómo seguir (otra clave, token u otro método).

Borra la carpeta `code\` que haya quedado a medias tras cada intento fallido.

## 6. Passphrase
Nunca pidas, escribas ni guardes el passphrase. Las claves lo tienen.
- Si el agente SSH ya tiene la clave cargada (`ssh-add -l` muestra la huella), el clon funciona solo.
- Si falla por `Permission denied` o passphrase, no reintentes. Dale al usuario el comando para ejecutar él mismo, **un paso a la vez**: el comando, espera su confirmación, y recién entonces el siguiente.
- Guardar el passphrase en un agente queda pendiente de definir con el usuario.

## 7. Cerrar
1. Crea `repos\<REPO>\knowledge\` y `repos\<REPO>\env\` con un `.gitkeep` en cada una.
2. Agrega una fila a `ATDEV\repos.md`: repo, descripción y stack (pendientes), proyectos (vacío).
3. Ofrece indexar con CodeGraph (no lo hagas sin que el usuario acepte). El índice va **fuera del clon**: ejecuta `codegraph init` con `repos\<REPO>\` como directorio de trabajo, para que se cree `repos\<REPO>\.codegraph\` y `code\` quede limpio. `ATDEV\.gitignore` ya ignora `repos/*/.codegraph/`. Verifica la primera vez que `codegraph status` y una consulta con `projectPath` = `repos\<REPO>\code` encuentran ese índice y que no se indexan `node_modules` ni `dist`; si algo falla, ajusta con un `codegraph.json` en `repos\<REPO>\`.
4. Reporta: ruta del clon, cuenta usada, rama actual y si se indexó.
5. Sugiere llenar `knowledge/` con lo aprendido al levantar el repo.
