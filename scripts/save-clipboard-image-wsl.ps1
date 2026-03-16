param(
    [Parameter(Position = 0)]
    [string]$OutputPath = "$env:TEMP\codex-clipboard.png"
)

Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

if (-not [System.Windows.Forms.Clipboard]::ContainsImage()) {
    Write-Error "Clipboard does not currently contain an image."
    exit 2
}

$image = [System.Windows.Forms.Clipboard]::GetImage()

if ($null -eq $image) {
    Write-Error "Clipboard image could not be read."
    exit 3
}

$directory = Split-Path -Parent $OutputPath
if ($directory -and -not (Test-Path -LiteralPath $directory)) {
    New-Item -ItemType Directory -Path $directory | Out-Null
}

$bitmap = New-Object System.Drawing.Bitmap($image)
try {
    $bitmap.Save($OutputPath, [System.Drawing.Imaging.ImageFormat]::Png)
    Write-Output $OutputPath
}
finally {
    $bitmap.Dispose()
    $image.Dispose()
}
