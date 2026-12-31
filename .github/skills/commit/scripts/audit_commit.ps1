$ErrorActionPreference = 'Stop'

$repositoryRoot = (Resolve-Path (Join-Path $PSScriptRoot '..\..\..\..')).Path
Push-Location $repositoryRoot

function Write-Result {
    param(
        [string]$Label,
        [bool]$Passed,
        [string]$Detail = ''
    )

    if ($Passed) {
        Write-Output "PASS $Label"
    }
    else {
        Write-Output "MISSING $Label"
    }

    if ($Detail) {
        Write-Output "  $Detail"
    }
}

function Test-Tool {
    param([string]$CommandName)

    return [bool](Get-Command $CommandName -CommandType Application -ErrorAction SilentlyContinue)
}

function Get-AuditFiles {
    param([string]$Directory)

    foreach ($item in Get-ChildItem -LiteralPath $Directory -Force) {
        if ($item.PSIsContainer) {
            if ($item.Name -in @('.dart_tool', 'build', '.idea')) {
                continue
            }

            Get-AuditFiles -Directory $item.FullName
            continue
        }

        $relativePath = $item.FullName.Substring($repositoryRoot.Length).TrimStart([char[]]@('\', '/'))
        if ($item.Extension -ieq '.iml') {
            continue
        }
        if ($relativePath -match '(?i)(^|[\\/])android[\\/]local\.properties$') {
            continue
        }

        Write-Output $relativePath
    }
}

function Invoke-GitNames {
    param([string[]]$Arguments)

    $output = @(& git @Arguments 2>$null)
    if ($LASTEXITCODE -ne 0) {
        throw "Read-only git query failed: git $($Arguments -join ' ')"
    }

    return @($output | ForEach-Object { "$_" } | Where-Object { $_ -ne '' })
}

try {
    Write-Output '=== Repository file inventory ==='
    foreach ($folder in @('Source-Code', 'apk', 'assets', 'setup')) {
        Write-Output "[$folder/]"
        if (-not (Test-Path -LiteralPath $folder -PathType Container)) {
            Write-Output '  MISSING directory'
            continue
        }

        $files = @(Get-AuditFiles -Directory (Join-Path $repositoryRoot $folder) | Sort-Object)
        if ($files.Count -eq 0) {
            Write-Output '  (no files)'
        }
        else {
            $files | ForEach-Object { Write-Output "  $_" }
        }
    }

    Write-Output ''
    Write-Output '=== Tools and project configuration ==='
    Write-Result 'Flutter available on PATH' (Test-Tool -CommandName 'flutter')
    Write-Result 'Git available on PATH' (Test-Tool -CommandName 'git')
    Write-Result 'Python available on PATH' (Test-Tool -CommandName 'python')
    Write-Result 'ADB available on PATH' (Test-Tool -CommandName 'adb')

    $openCodeInstalled = Test-Tool -CommandName 'opencode'
    Write-Result 'OpenCode installed' $openCodeInstalled

    $openCodeConfigValid = $false
    $configPath = Join-Path $repositoryRoot 'opencode.json'
    if (Test-Path -LiteralPath $configPath -PathType Leaf) {
        try {
            $config = Get-Content -LiteralPath $configPath -Raw | ConvertFrom-Json
            $skillPathConfigured = @($config.skills) -contains './.github/skills'
            $commitCommandConfigured = $null -ne $config.commands.commit
            $instructionPathConfigured = @($config.instructions) -contains 'setup/AGENTS.md'
            $commandTemplateValid = $config.commands.commit.template -eq '{file:setup/COMMIT_COMMAND.md}'
            $openCodeConfigValid = $skillPathConfigured -and $commitCommandConfigured -and
                $instructionPathConfigured -and $commandTemplateValid
        }
        catch {
            $openCodeConfigValid = $false
        }
    }
    Write-Result 'OpenCode project config valid' $openCodeConfigValid

    Write-Output ''
    Write-Output '=== Required workflow files ==='
    $requiredPaths = @(
        'setup/.agents/skills/commit-progression-changelog-builder/SKILL.md',
        '.github/skills/commit/SKILL.md',
        'setup/AGENTS.md',
        'setup/COMMIT_COMMAND.md',
        'opencode.json',
        'setup/keylogger/Windows/logs/.gitkeep'
    )
    foreach ($path in $requiredPaths) {
        Write-Result $path (Test-Path -LiteralPath $path -PathType Leaf)
    }
    Write-Output '  Keylogger log contents were not opened or displayed.'

    Write-Output ''
    Write-Output '=== Git state ==='
    $branchName = [string](Invoke-GitNames -Arguments @('branch', '--show-current') | Select-Object -First 1)
    if ([string]::IsNullOrWhiteSpace($branchName)) {
        Write-Output 'Branch: (detached HEAD)'
    }
    else {
        Write-Output "Branch: $branchName"
    }

    $remotes = Invoke-GitNames -Arguments @('remote')
    Write-Result 'origin remote configured' ($remotes -contains 'origin')

    foreach ($section in @(
        @{ Label = 'Staged'; Arguments = @('diff', '--cached', '--name-only') },
        @{ Label = 'Unstaged'; Arguments = @('diff', '--name-only') },
        @{ Label = 'Untracked'; Arguments = @('ls-files', '--others', '--exclude-standard') }
    )) {
        Write-Output "$($section.Label) files:"
        $paths = Invoke-GitNames -Arguments $section.Arguments
        if ($paths.Count -eq 0) {
            Write-Output '  (none)'
        }
        else {
            $paths | ForEach-Object { Write-Output "  $_" }
        }
    }
}
finally {
    Pop-Location
}
