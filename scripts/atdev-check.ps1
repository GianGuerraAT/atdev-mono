# Hook Stop de Claude Code. Revisa si ATDEV quedó desalineado.
# Silencioso si todo está alineado, si el chat no es de ATDEV o si el desajuste ya se avisó.
# Nunca bloquea por un error propio: ante cualquier fallo sale en silencio.
try {
    [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
    $raw = [Console]::In.ReadToEnd()
    $in = $null
    if ($raw) { $in = $raw | ConvertFrom-Json }
    $root = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path

    # Solo actúa en chats abiertos dentro de ATDEV
    if ($in -and $in.cwd) {
        $cwd = ([string]$in.cwd).Replace('/', '\').TrimEnd('\')
        if (-not ($cwd + '\').StartsWith($root + '\', [StringComparison]::OrdinalIgnoreCase)) { exit 0 }
    }
    # Evita bucles: si ya se continuó por este hook, no vuelve a bloquear
    if ($in -and $in.stop_hook_active) { exit 0 }

    $issues = New-Object System.Collections.Generic.List[string]

    # Repos reales y enlaces por proyecto
    $repoDirs = @()
    if (Test-Path "$root\repos") { $repoDirs = @(Get-ChildItem "$root\repos" -Directory | ForEach-Object { $_.Name }) }
    $links = @{}   # proyecto -> nombres de repos enlazados
    if (Test-Path "$root\projects") {
        foreach ($p in Get-ChildItem "$root\projects" -Directory) {
            $r = "$($p.FullName)\repos"
            $names = @()
            if (Test-Path $r) { $names = @(Get-ChildItem $r -Directory | ForEach-Object { $_.Name }) }
            $links[$p.Name] = $names
        }
    }

    # repos.md: filas "| REPO | desc | stack | proyectos |"
    $rows = @{}
    if (Test-Path "$root\repos.md") {
        foreach ($l in Get-Content "$root\repos.md" -Encoding UTF8) {
            if ($l -cmatch '^\|\s*([A-Z0-9][A-Z0-9._-]*)\s*\|') {
                $cells = $l.Trim().Trim('|').Split('|')
                $rows[$Matches[1]] = $cells[$cells.Count - 1].Trim()
            }
        }
    }

    # A. Repos sin fila en repos.md
    foreach ($n in $repoDirs) {
        if (-not $rows.ContainsKey($n)) { $issues.Add("repo $n sin fila en repos.md") }
    }
    # B. Columna Proyectos de repos.md vs enlaces reales
    foreach ($n in $rows.Keys) {
        $real = @($links.Keys | Where-Object { $links[$_] -contains $n } | Sort-Object)
        $doc = @(($rows[$n] -split ',') | ForEach-Object { $_.Trim() } | Where-Object { $_ } | Sort-Object)
        if (($real -join ',') -ne ($doc -join ',')) { $issues.Add("columna Proyectos de $n en repos.md") }
    }
    # C. Sección Repos del AGENTS.md de cada proyecto vs enlaces
    foreach ($proj in $links.Keys) {
        $f = "$root\projects\$proj\AGENTS.md"
        if (-not (Test-Path $f)) { continue }
        $t = Get-Content $f -Raw -Encoding UTF8
        if ($t -notmatch '(?s)<!-- atdev:repos -->(.*?)<!-- /atdev:repos -->') { $issues.Add("AGENTS.md de $proj sin marcas atdev:repos"); continue }
        $listed = @([regex]::Matches($Matches[1], '(?m)^- ([^:\r\n]+):') | ForEach-Object { $_.Groups[1].Value.Trim() } | Sort-Object)
        $real = @($links[$proj] | Sort-Object)
        if (($listed -join ',') -ne ($real -join ',')) { $issues.Add("lista de repos en AGENTS.md de $proj") }
    }

    $state = Join-Path $env:TEMP 'atdev-check-last.txt'
    if ($issues.Count -eq 0) {
        if (Test-Path $state) { Remove-Item $state -Force }
        exit 0
    }
    $sig = ($issues | Sort-Object) -join '|'
    if ((Test-Path $state) -and ((Get-Content $state -Raw -Encoding UTF8).Trim() -eq $sig)) { exit 0 }
    Set-Content $state $sig -Encoding UTF8

    $msg = 'ATDEV desalineado: ' + ($issues -join '; ') + '. Ejecuta la skill atdev-sincronizar y reporta el resultado en una línea.'
    @{ decision = 'block'; reason = $msg } | ConvertTo-Json -Compress
    exit 0
}
catch { exit 0 }
