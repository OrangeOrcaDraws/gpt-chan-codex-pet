# Install GPT-chan into the current user's Codex pet directory.
[CmdletBinding()]
param()
$ErrorActionPreference = 'Stop'
$codexRoot = if ($env:CODEX_HOME) { $env:CODEX_HOME } else { Join-Path $HOME '.codex' }
$petsDir = Join-Path $codexRoot 'pets'
$target = Join-Path $petsDir 'gpt-chan'
$files = @('pet.json', 'spritesheet.webp')

foreach ($file in $files) {
    $source = Join-Path $PSScriptRoot $file
    if (!(Test-Path -LiteralPath $source -PathType Leaf) -or (Get-Item -LiteralPath $source).Length -eq 0) {
        throw "Missing package file: $source"
    }
}

[void][System.IO.Directory]::CreateDirectory($petsDir)
$token = [guid]::NewGuid().ToString('N')
$stage = Join-Path $petsDir ".gpt-chan-install.$token"
[void][System.IO.Directory]::CreateDirectory($stage)
$backup = $null

try {
    foreach ($file in $files) {
        Copy-Item -LiteralPath (Join-Path $PSScriptRoot $file) -Destination $stage
    }

    if (Test-Path -LiteralPath $target) {
        $stamp = [DateTime]::UtcNow.ToString('yyyyMMddTHHmmssZ')
        $backupRoot = Join-Path (Join-Path $codexRoot 'pet-backups') "gpt-chan-$stamp.$token"
        [void][System.IO.Directory]::CreateDirectory($backupRoot)
        $backupPath = Join-Path $backupRoot 'gpt-chan'
        Move-Item -LiteralPath $target -Destination $backupPath
        $backup = $backupPath
        Write-Host "Backup: $backup"
    }

    Move-Item -LiteralPath $stage -Destination $target
    Write-Host "Installed GPT-chan at $target"
}
catch {
    if ($backup -and !(Test-Path -LiteralPath $target)) {
        Move-Item -LiteralPath $backup -Destination $target
    }
    throw
}
finally {
    if (Test-Path -LiteralPath $stage) {
        foreach ($file in $files) {
            $stagedFile = Join-Path $stage $file
            if (Test-Path -LiteralPath $stagedFile) { Remove-Item -LiteralPath $stagedFile }
        }
        Remove-Item -LiteralPath $stage
    }
}
