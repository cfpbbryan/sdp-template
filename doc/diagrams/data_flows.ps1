# Draws where each target's data comes from, in Visio. Needs Visio. Saves ~/Downloads/data-flows.vsdx.
$v = New-Object -ComObject Visio.Application
$doc = $v.Documents.Add("")
$p = $doc.Pages.Item(1)
$p.AutoSize = $false   # keep the page from growing when a shape nears the edge
$p.PageSheet.CellsU("PageWidth").FormulaU = "13.6 in"
$p.PageSheet.CellsU("PageHeight").FormulaU = "8.2 in"

function Box($x, $y, $text, $fill, $line, $w = 1.15, $h = 0.65) {
    $s = $p.DrawRectangle($x - $w/2, $y - $h/2, $x + $w/2, $y + $h/2)
    $s.Text = $text
    $s.CellsU("FillForegnd").FormulaU = "RGB($fill)"
    $s.CellsU("LineColor").FormulaU = "RGB($line)"
    $s.CellsU("Rounding").FormulaU = "0.08 in"
    $s.CellsU("Char.Size").FormulaU = "12 pt"
    $s
}
function Label($x1, $y1, $x2, $y2, $text, $size, $color, $bold = "0", $align = "0") {
    $s = $p.DrawRectangle($x1, $y1, $x2, $y2)
    $s.Text = $text
    $s.CellsU("LinePattern").FormulaU = "0"; $s.CellsU("FillPattern").FormulaU = "0"
    $s.CellsU("Para.HorzAlign").FormulaU = $align
    $s.CellsU("Char.Size").FormulaU = $size; $s.CellsU("Char.Style").FormulaU = $bold
    $s.CellsU("Char.Color").FormulaU = "RGB($color)"
}
function Lane($y, $name, $note, $fill, $line) {
    $s = $p.DrawRectangle(0.3, $y - 0.65, 13.3, $y + 0.65)
    $s.CellsU("FillForegnd").FormulaU = "RGB($fill)"
    $s.CellsU("LineColor").FormulaU = "RGB($line)"
    $s.CellsU("LineWeight").FormulaU = "2 pt"
    $s.CellsU("Rounding").FormulaU = "0.15 in"
    Label 0.4 ($y - 0.02) 2.8 ($y + 0.42) $name "18 pt" $line "1"
    Label 0.4 ($y - 0.45) 2.8 ($y - 0.02) $note "11 pt" $line
}
# A straight or right-angled arrow through the points x1, y1, x2, y2, ...
function Arrow([double[]]$points) {
    $l = $p.DrawPolyline($points, 0)
    $l.CellsU("LineWeight").FormulaU = "2.25 pt"
    $l.CellsU("EndArrow").FormulaU = "4"
    $l.CellsU("FillPattern").FormulaU = "0"
}
# Raises a box's last character, a note number.
function Mark($s) {
    $c = $s.Characters; $c.Begin = $s.Text.Length - 1; $c.End = $s.Text.Length
    $c.CharProps(4) = 1   # 4 is the position: 1 is superscript
}
# inbox and files, then bronze, silver and gold
function Raw($y, $line, $idle = $false, $files = "files") {
    foreach ($b in @(@($x.inbox, "inbox"), @($x.files, $files))) {
        if ($idle) {
            $s = Box $b[0] $y "$($b[1])`nnot used" $grayBg $gray
            $s.CellsU("LinePattern").FormulaU = "2"
            $s.CellsU("Char.Color").FormulaU = "RGB($gray)"
        } else {
            $s = Box $b[0] $y $b[1] $white $line
        }
        if ($b[1] -match '\d$') { Mark $s }
    }
    if (-not $idle) { Arrow ($x.inbox + 0.575), $y, ($x.files - 0.575), $y }
}
function Tables($y, $line) {
    foreach ($t in "bronze", "silver", "gold") { Box $x[$t] $y $t $white $line | Out-Null }
    Arrow ($x.bronze + 0.575), $y, ($x.silver - 0.575), $y
    Arrow ($x.silver + 0.575), $y, ($x.gold - 0.575), $y
}

$white = "255,255,255"; $black = "30,30,30"
$teal = "0,128,140";   $tealBg = "210,236,240"
$tan = "200,120,0";    $tanBg = "248,232,208"
$red = "170,20,40";    $redBg = "245,215,220"
$gray = "120,120,120"; $grayBg = "242,242,242"
$x = @{ source = 4.0; inbox = 6.1; files = 7.6; bronze = 9.55; silver = 11.05; gold = 12.55 }

Label 0.3 7.5 13.3 8.1 "Data Flows" "28 pt" "40,40,40" "1" "1"
Label 3.0 7.0 5.0 7.35 "source" "14 pt" $gray "1" "1"
Label 5.5 7.0 8.2 7.35 "raw volumes" "14 pt" $gray "1" "1"
Label 8.95 7.0 13.15 7.35 "schemas" "14 pt" $gray "1" "1"

$dev = 6.25; $test = 4.75; $reads = 3.25; $prod = 1.75
Lane $dev   "dev" "downgraded files:`nno real values" $tealBg $teal
Lane $test  "staging: testing" "a few real files`npoint_to_prod: false" $tanBg $tan
Lane $reads "staging: reads prod" "later`npoint_to_prod: true" $tanBg $tan
Lane $prod  "prod" "real data" $redBg $red

Box $x.source $dev "Downgraded/Fake data`nfrom your PC" $white $teal 2.0 | Out-Null
Box $x.source $test "2-3 files`ncopied from prod" $white $tan 2.0 | Out-Null
Mark (Box $x.source $prod "Data Ops1" $white $red 2.0)

Raw $dev $teal
Raw $test $tan
Raw $reads $tan $true
Raw $prod $red $false "files2"   # only prod points at note 2
Tables $dev $teal
Tables $test $tan
Tables $reads $tan
Tables $prod $red

foreach ($y in $dev, $test, $prod) {
    Arrow ($x.source + 1.0), $y, ($x.inbox - 0.575), $y
    Arrow ($x.files + 0.575), $y, ($x.bronze - 0.575), $y
}
# staging reads prod's files: up from prod's line into staging's bronze
Arrow 8.55, $prod, 8.55, $reads, ($x.bronze - 0.575), $reads
Label 7.15 2.35 8.5 2.65 "reads prod's files" "11 pt" $black "1" "2"

Label 0.3 0.7 5.0 0.95 "Notes" "11 pt" $gray "1"
Label 0.3 0.42 5.0 0.67 "1. Data Ops handles the uploads." "11 pt" $black
Label 0.3 0.17 5.0 0.42 "2. An S3 bucket with Object Lock." "11 pt" $black

$out = "$HOME\Downloads\data-flows.vsdx"
$doc.SaveAs($out)
if ($args[0]) { $p.Export($args[0]) }   # optional preview PNG
$doc.Close(); $v.Quit()
Invoke-Item $out
