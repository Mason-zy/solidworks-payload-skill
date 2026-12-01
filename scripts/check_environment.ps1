[CmdletBinding()]
param(
    [switch]$ProbeRunning,
    [switch]$ProbeCodexMcp,
    [switch]$Json
)

$ErrorActionPreference = 'Stop'
if (-not $IsWindows -and $PSVersionTable.PSEdition -eq 'Core') {
    throw 'This check is for Windows SOLIDWORKS installations.'
}

$installRoots = @(
    'Registry::HKEY_LOCAL_MACHINE\SOFTWARE\SolidWorks',
    'Registry::HKEY_LOCAL_MACHINE\SOFTWARE\WOW6432Node\SolidWorks'
)
$releases = @()
foreach ($root in $installRoots) {
    if (Test-Path -LiteralPath $root) {
        $releases += Get-ChildItem -LiteralPath $root -ErrorAction SilentlyContinue |
            Where-Object { $_.PSChildName -match '^SOLIDWORKS\s+\d{4}$' } |
            Select-Object -ExpandProperty PSChildName
    }
}
$releases = @($releases | Sort-Object -Unique)

$comRegistered = Test-Path -LiteralPath 'Registry::HKEY_CLASSES_ROOT\SldWorks.Application\CLSID'
$exePaths = @(
    "$env:ProgramFiles\SOLIDWORKS Corp\SOLIDWORKS\SLDWORKS.exe",
    "$env:ProgramFiles\SOLIDWORKS\SLDWORKS.exe"
) | Where-Object { $_ -and (Test-Path -LiteralPath $_) }

$templateRoots = @(
    "$env:ProgramData\SOLIDWORKS",
    "$env:ProgramData\SolidWorks"
) | Where-Object { $_ -and (Test-Path -LiteralPath $_) }
$templates = @()
foreach ($root in $templateRoots) {
    $templates += Get-ChildItem -LiteralPath $root -Filter '*.prtdot' -File -Recurse -ErrorAction SilentlyContinue |
        Select-Object -First 12 -ExpandProperty FullName
}
$templates = @($templates | Sort-Object -Unique)

$running = $false
$revision = $null
$simulationAddin = 'not probed'
$probeError = $null
$mcpState = 'not probed'
$mcpNames = @()
if ($ProbeCodexMcp) {
    $codexCommand = Get-Command codex -ErrorAction SilentlyContinue
    if ($null -eq $codexCommand) {
        $mcpState = 'Codex CLI not found; inspect the active AI host separately'
    } else {
        try {
            $mcpOutput = @(& codex mcp list 2>&1)
            if ($LASTEXITCODE -eq 0) {
                $mcpNames = @($mcpOutput | Where-Object { $_ -match 'solidworks|solid-works' } | ForEach-Object { [string]$_ })
                $mcpState = if ($mcpNames.Count) { 'SOLIDWORKS MCP entry found in Codex CLI' } else { 'no SOLIDWORKS MCP entry found in Codex CLI' }
            } else {
                $mcpState = 'Codex CLI MCP query failed'
            }
        } catch {
            $mcpState = "Codex CLI MCP query failed: $($_.Exception.Message)"
        }
    }
}
if ($ProbeRunning) {
    $runningProcesses = @(Get-CimInstance Win32_Process -Filter "Name = 'SLDWORKS.exe'" -ErrorAction SilentlyContinue)
    $running = $runningProcesses.Count -gt 0
    if ($running) {
        if ($PSVersionTable.PSEdition -ne 'Desktop') {
            $probeError = 'Run under Windows PowerShell 5.1 to inspect the active COM session and add-in.'
        } else {
            try {
                $sw = [System.Runtime.InteropServices.Marshal]::GetActiveObject('SldWorks.Application')
                if ($null -ne $sw) {
                    $revision = [string]$sw.RevisionNumber()
                    try {
                        $addin = $sw.GetAddInObject('SldWorks.Simulation')
                        $simulationAddin = if ($null -ne $addin) { 'loaded' } else { 'not loaded or unavailable' }
                    } catch {
                        $simulationAddin = 'could not query'
                    }
                }
            } catch {
                $probeError = $_.Exception.Message
            }
        }
    }
}

$result = [pscustomobject]@{
    platform = 'Windows'
    registry_releases = $releases
    com_registered = [bool]$comRegistered
    executable_paths = @($exePaths)
    sample_part_templates = $templates
    running_session = $running
    running_revision = $revision
    simulation_addin_state = $simulationAddin
    running_probe_error = $probeError
    mcp_state = $mcpState
    mcp_matching_entries = $mcpNames
    interpretation = 'Registration and add-in presence do not verify license or nonlinear solver availability.'
}

if ($Json) {
    $result | ConvertTo-Json -Depth 5
} else {
    $result | Format-List
}
