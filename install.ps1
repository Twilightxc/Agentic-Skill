<#
.SYNOPSIS
Installs the Agentic-Skill `skills/` folder into the current directory.
.PARAMETER Ref
Branch or tag to install from. Defaults to "main".
.PARAMETER Destination
Target folder name in the current directory. Defaults to "skills".
#>
param(
    [string]$Ref = "main",
    [string]$Destination = "skills"
)

$ErrorActionPreference = "Stop"
$Repo = "https://github.com/Twilightxc/Agentic-Skill.git"

if (Test-Path $Destination) {
    throw "'$Destination' already exists in the current directory. Remove it or pass -Destination <name>."
}

$temp = Join-Path ([System.IO.Path]::GetTempPath()) "agentic-skill-$([guid]::NewGuid())"

try {
    git clone --quiet --depth 1 --branch $Ref $Repo $temp
    if ($LASTEXITCODE -ne 0) {
        throw "git clone failed (exit code $LASTEXITCODE)"
    }
    Copy-Item -Path (Join-Path $temp "skills") -Destination $Destination -Recurse
} finally {
    Remove-Item -Path $temp -Recurse -Force -ErrorAction SilentlyContinue
}

Write-Host "Installed skills/ -> $Destination"
Write-Host "Point your agent runtime's system instruction at $Destination/global_router.md"
