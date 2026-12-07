$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing
$root = $PSScriptRoot
$png = Join-Path $root 'air_logo.png'
if (!(Test-Path $png)) { $png = Join-Path $root 'src\air_logo.png' }
if (!(Test-Path $png)) { Write-Host 'No air_logo.png; using default icon'; exit 0 }
$img = [System.Drawing.Image]::FromFile($png)
try {
 $sizes = @(16,32,48,64,128,256)
 $images = @()
 foreach ($size in $sizes) {
  $bmp = New-Object System.Drawing.Bitmap($size,$size)
  $g = [System.Drawing.Graphics]::FromImage($bmp)
  $ms = New-Object System.IO.MemoryStream
  try {
   $g.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
   $scale = [Math]::Min($size/$img.Width,$size/$img.Height)
   $w = [int]($img.Width*$scale); $h = [int]($img.Height*$scale)
   $g.DrawImage($img,[int](($size-$w)/2),[int](($size-$h)/2),$w,$h)
   $bmp.Save($ms,[System.Drawing.Imaging.ImageFormat]::Png)
   $images += ,($ms.ToArray())
  } finally { $g.Dispose(); $bmp.Dispose(); $ms.Dispose() }
 }
} finally { $img.Dispose() }
$dest = Join-Path $root 'src\air_logo.png'
if ($png -ne $dest) { Copy-Item $png $dest -Force }
$fs = [IO.File]::Create((Join-Path $root 'src\air_logo.ico'))
$bw = New-Object IO.BinaryWriter($fs)
try {
 $bw.Write([uint16]0); $bw.Write([uint16]1); $bw.Write([uint16]$sizes.Count)
 $offset = 6 + 16*$sizes.Count
 for ($i=0;$i -lt $sizes.Count;$i++) {
  $n = $sizes[$i] % 256
  $bw.Write([byte]$n); $bw.Write([byte]$n); $bw.Write([byte]0); $bw.Write([byte]0)
  $bw.Write([uint16]1); $bw.Write([uint16]32); $bw.Write([uint32]$images[$i].Length); $bw.Write([uint32]$offset)
  $offset += $images[$i].Length
 }
 foreach ($bytes in $images) { $bw.Write([byte[]]$bytes) }
} finally { $bw.Dispose() }
