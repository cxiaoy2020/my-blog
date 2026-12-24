Add-Type -AssemblyName System.Drawing
$dir = 'E:\aipros\ddd\seaside-homestay\_assets'
$maxW = 1400
Get-ChildItem -Path $dir -Filter *.jpg | ForEach-Object {
  $file = $_
  $img = [System.Drawing.Image]::FromFile($file.FullName)
  $w = $img.Width; $h = $img.Height
  if ($w -gt $maxW) {
    $nw = $maxW
    $nh = [int]($h * $maxW / $w)
    $bmp = New-Object System.Drawing.Bitmap($nw, $nh)
    $g = [System.Drawing.Graphics]::FromImage($bmp)
    $g.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
    $g.DrawImage($img, 0, 0, $nw, $nh)
    $g.Dispose()
    $img.Dispose()
    $out = Join-Path $dir ('r_' + $file.Name)
    $bmp.Save($out, [System.Drawing.Imaging.ImageFormat]::Jpeg)
    $bmp.Dispose()
    Write-Output ($file.Name + ' -> ' + $nw + 'x' + $nh)
  } else {
    Copy-Item $file.FullName (Join-Path $dir ('r_' + $file.Name)) -Force
    Write-Output ($file.Name + ' kept ' + $w + 'x' + $h)
    $img.Dispose()
  }
}
Get-ChildItem -Path $dir -Filter r_*.jpg | Select-Object Name,Length | Format-Table -AutoSize
