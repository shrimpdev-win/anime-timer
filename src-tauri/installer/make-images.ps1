# Generates the NSIS installer artwork (sidebar.bmp, header.bmp) next to this script.
# Drawn at 2x the NSIS control size (164x314, 150x57) so it stays sharp on high-DPI screens.
Add-Type -AssemblyName System.Drawing
$dir = Split-Path -Parent $MyInvocation.MyCommand.Path

function Col($hex) { [System.Drawing.ColorTranslator]::FromHtml($hex) }
function Brush($hex) { New-Object System.Drawing.SolidBrush (Col $hex) }
function Font($name, $px, $style = 'Regular') { New-Object System.Drawing.Font($name, $px, [System.Drawing.FontStyle]$style, [System.Drawing.GraphicsUnit]::Pixel) }
function RoundRect($g, $brush, $x, $y, $w, $h, $r) {
  $p = New-Object System.Drawing.Drawing2D.GraphicsPath
  $d = $r * 2
  $p.AddArc($x, $y, $d, $d, 180, 90); $p.AddArc($x + $w - $d, $y, $d, $d, 270, 90)
  $p.AddArc($x + $w - $d, $y + $h - $d, $d, $d, 0, 90); $p.AddArc($x, $y + $h - $d, $d, $d, 90, 90)
  $p.CloseFigure(); $g.FillPath($brush, $p); $p.Dispose()
}
function NewCanvas($w, $h, $bg) {
  $bmp = New-Object System.Drawing.Bitmap($w, $h, [System.Drawing.Imaging.PixelFormat]::Format24bppRgb)
  $g = [System.Drawing.Graphics]::FromImage($bmp)
  $g.SmoothingMode = 'AntiAlias'; $g.TextRenderingHint = 'AntiAlias'
  $g.Clear((Col $bg))
  return $bmp, $g
}
# Draws "sec + frame" starting at ($x, baseline-top $y); returns the right edge.
function Readout($g, $x, $y, $size, $sec, $frm, $fg, $dim, $acc) {
  $big = Font 'Segoe UI Semibold' $size; $plus = Font 'Segoe UI' ($size * 0.5)
  $fmt = [System.Drawing.StringFormat]::GenericTypographic
  $g.DrawString($sec, $big, (Brush $fg), $x, $y, $fmt); $x += $g.MeasureString($sec, $big, 999, $fmt).Width + $size * 0.16
  $g.DrawString('+', $plus, (Brush $dim), $x, $y + $size * 0.5, $fmt); $x += $g.MeasureString('+', $plus, 999, $fmt).Width + $size * 0.16
  $g.DrawString($frm, $big, (Brush $acc), $x, $y, $fmt); $x += $g.MeasureString($frm, $big, 999, $fmt).Width
  return $x
}

# ---- sidebar: 328 x 628 (welcome / finish pages) ----
$bmp, $g = NewCanvas 328 628 '#151517'
RoundRect $g (Brush '#232327') 28 150 272 196 26
$g.DrawString('초', (Font 'Malgun Gothic' 17), (Brush '#83838b'), 50, 174)
$g.DrawString('프레임', (Font 'Malgun Gothic' 17), (Brush '#83838b'), 138, 174)
[void](Readout $g 52 196 92 '1' '12' '#f4f4f5' '#83838b' '#ff8b3d')
for ($i = 0; $i -lt 24; $i++) {
  $c = if ($i -lt 12) { '#ff8b3d' } else { '#36363c' }
  RoundRect $g (Brush $c) (52 + $i * 9.4) 316 6.4 7 3
}
RoundRect $g (Brush '#ff8b3d') 28 360 128 54 16
$g.FillPolygon((Brush '#1c0e03'), [System.Drawing.PointF[]]@((New-Object System.Drawing.PointF 82, 375), (New-Object System.Drawing.PointF 82, 399), (New-Object System.Drawing.PointF 103, 387)))
RoundRect $g (Brush '#232327') 166 360 62 54 16
RoundRect $g (Brush '#232327') 238 360 62 54 16
$g.DrawString('Anime Timer', (Font 'Segoe UI Semibold' 34), (Brush '#f4f4f5'), 24, 500)
$g.DrawString('애니메이션 프레임 스톱워치', (Font 'Malgun Gothic' 21), (Brush '#a0a0a8'), 27, 548)
$g.Dispose(); $bmp.Save("$dir\sidebar.bmp", [System.Drawing.Imaging.ImageFormat]::Bmp); $bmp.Dispose()

# ---- header: 300 x 114 (top-right of the inner pages, on a white header) ----
$bmp, $g = NewCanvas 300 114 '#ffffff'
RoundRect $g (Brush '#151517') 96 17 188 80 20
[void](Readout $g 122 24 58 '1' '12' '#f4f4f5' '#83838b' '#ff8b3d')
$g.Dispose(); $bmp.Save("$dir\header.bmp", [System.Drawing.Imaging.ImageFormat]::Bmp); $bmp.Dispose()
"written: $dir\sidebar.bmp, $dir\header.bmp"
