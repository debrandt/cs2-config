param()

# install.ps1 - copy autoexec.cfg to a hardcoded Counter-Strike config folder
$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
$source = Join-Path $scriptDir 'autoexec.cfg'

if (-not (Test-Path $source)) {
    Write-Error "Source file not found: $source"
    exit 1
}

# Hardcoded target path (matches README instruction)
$target = 'C:\Program Files (x86)\Steam\steamapps\common\Counter-Strike Global Offensive\game\csgo\cfg'

if (-not (Test-Path $target)) {
    Write-Error "Target path '$target' does not exist. Counter-Strike does not appear to be installed; please install Counter-Strike or verify the path in install.ps1."
    exit 1
}

$dest = Join-Path $target (Split-Path $source -Leaf)
Write-Host "Copying '$source' -> '$dest'"
try {
    Copy-Item -Path $source -Destination $dest -Force -ErrorAction Stop
    Write-Host "Copied successfully."
} catch [System.UnauthorizedAccessException] {
    Write-Error "Permission denied. Try running PowerShell as Administrator."
    exit 1
} catch {
    Write-Error "Copy failed: $_"
    exit 1
}
