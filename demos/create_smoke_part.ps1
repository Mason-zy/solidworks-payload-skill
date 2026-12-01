[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [ValidateScript({ Test-Path -LiteralPath $_ -PathType Leaf })]
    [string]$PartTemplate,
    [Parameter(Mandatory = $true)]
    [string]$OutputDirectory,
    [switch]$AttachRunning
)

$ErrorActionPreference = 'Stop'
if ($PSVersionTable.PSEdition -ne 'Desktop') {
    throw 'Run this COM demo with Windows PowerShell 5.1 (powershell.exe).'
}
$output = [System.IO.Path]::GetFullPath($OutputDirectory)
New-Item -ItemType Directory -Path $output -Force | Out-Null
$target = Join-Path $output 'smoke_plate.SLDPRT'
if (Test-Path -LiteralPath $target) {
    throw "Refusing to overwrite existing file: $target"
}

if ($AttachRunning) {
    $sw = [System.Runtime.InteropServices.Marshal]::GetActiveObject('SldWorks.Application')
} else {
    $sw = New-Object -ComObject SldWorks.Application
}
if ($null -eq $sw) { throw 'Could not obtain SOLIDWORKS COM application.' }
$sw.Visible = $true

$model = $sw.NewDocument([System.IO.Path]::GetFullPath($PartTemplate), 0, 0, 0)
if ($null -eq $model) { throw 'NewDocument failed. Check the part template and SOLIDWORKS license.' }

# Internal feature type avoids localized names such as "Front Plane".
$plane = $model.FirstFeature()
while ($null -ne $plane -and $plane.GetTypeName2() -ne 'RefPlane') {
    $plane = $plane.GetNextFeature()
}
if ($null -eq $plane -or -not $plane.Select2($false, 0)) {
    throw 'Could not select a reference plane.'
}

$sketch = $model.SketchManager
$sketch.InsertSketch($true)
$null = $sketch.CreateCornerRectangle(-0.020, -0.010, 0, 0.020, 0.010, 0)
$sketch.InsertSketch($true)

# SOLIDWORKS API dimensions are metres. This creates a 5 mm boss.
$boss = $model.FeatureManager.FeatureExtrusion3(
    $true, $false, $false, 0, 0, 0.005, 0.0,
    $false, $false, $false, $false, 0.0, 0.0,
    $false, $false, $false, $false, $true, $true, $true,
    0, 0.0, $false
)
if ($null -eq $boss) { throw 'Boss extrusion failed; no native part was saved.' }
$null = $model.ForceRebuild3($false)
$saveStatus = $model.SaveAs3($target, 0, 0)
# Legacy IModelDoc2.SaveAs3 normally returns an integer error code: zero is success.
if ($saveStatus -is [bool]) {
    $saved = $saveStatus
} else {
    $saved = ($null -ne $saveStatus -and [int]$saveStatus -eq 0)
}
if (-not $saved -or -not (Test-Path -LiteralPath $target -PathType Leaf)) {
    throw "SOLIDWORKS SaveAs3 failed (status: $saveStatus): $target"
}
Write-Output "Created: $target"
Write-Output "Open the part and inspect its sketch, boss feature, and 40 x 20 x 5 mm dimensions."
