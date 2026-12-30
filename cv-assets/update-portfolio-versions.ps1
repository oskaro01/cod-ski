[CmdletBinding()]
param([switch]$ExportPdf)

$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.IO.Compression.FileSystem
Add-Type -AssemblyName System.IO.Compression
$root = Split-Path -Parent $PSScriptRoot
$output = Join-Path $root 'cv-versions'
$url = 'https://port-main-m.vercel.app/'
$w = 'http://schemas.openxmlformats.org/wordprocessingml/2006/main'
$r = 'http://schemas.openxmlformats.org/officeDocument/2006/relationships'
$package = 'http://schemas.openxmlformats.org/package/2006/relationships'
$items = @(
  @{ Source = 'Cv1.1-without-photo-docx.docx'; Name = 'CV-Sabit-Al-Hasan-Without-Photo'; Photo = $false },
  @{ Source = 'Cv2.1-docx.docx'; Name = 'CV-Sabit-Al-Hasan-With-Photo'; Photo = $true }
)
New-Item -ItemType Directory -Path $output -Force | Out-Null

function Read-Part($zip, $name) {
  $reader = [IO.StreamReader]::new($zip.GetEntry($name).Open())
  try {
    $xml = [Xml.XmlDocument]::new()
    $xml.PreserveWhitespace = $true
    $xml.LoadXml($reader.ReadToEnd())
    return ,$xml
  } finally { $reader.Dispose() }
}

function Write-Part($zip, $name, $xml) {
  $zip.GetEntry($name).Delete()
  $entry = $zip.CreateEntry($name, [IO.Compression.CompressionLevel]::Optimal)
  $writer = [IO.StreamWriter]::new($entry.Open(), [Text.UTF8Encoding]::new($false))
  try { $xml.Save($writer) } finally { $writer.Dispose() }
}

function New-Run($document, $properties, $text) {
  $run = $document.CreateElement('w', 'r', $w)
  if ($properties) { [void]$run.AppendChild($properties.CloneNode($true)) }
  $value = $document.CreateElement('w', 't', $w)
  $space = $document.CreateAttribute('xml', 'space', 'http://www.w3.org/XML/1998/namespace')
  $space.Value = 'preserve'
  [void]$value.Attributes.Append($space)
  $value.InnerText = $text
  [void]$run.AppendChild($value)
  return ,$run
}

$results = @()
foreach ($item in $items) {
  $source = Join-Path ([Environment]::GetFolderPath('UserProfile')) ('Downloads\' + $item.Source)
  $target = Join-Path $output ($item.Name + '.docx')
  $originalHash = (Get-FileHash -LiteralPath $source -Algorithm SHA256).Hash
  [IO.File]::Copy($source, $target, $true)
  $zip = [IO.Compression.ZipFile]::Open($target, [IO.Compression.ZipArchiveMode]::Update)
  try {
    $document = Read-Part $zip 'word/document.xml'
    $relations = Read-Part $zip 'word/_rels/document.xml.rels'
    $ns = [Xml.XmlNamespaceManager]::new($document.NameTable)
    $ns.AddNamespace('w', $w)
    $ns.AddNamespace('r', $r)
    $portfolio = @($relations.DocumentElement.ChildNodes | Where-Object {
      $_.GetAttribute('Type') -eq ($r + '/hyperlink') -and $_.GetAttribute('Target') -eq $url
    }) | Select-Object -First 1
    $relationsChanged = $false
    if (-not $portfolio) {
      $id = 'rIdPortfolio'
      while (@($relations.DocumentElement.ChildNodes | Where-Object { $_.GetAttribute('Id') -eq $id }).Count) { $id += '1' }
      $portfolio = $relations.CreateElement('Relationship', $package)
      $portfolio.SetAttribute('Id', $id)
      $portfolio.SetAttribute('Type', $r + '/hyperlink')
      $portfolio.SetAttribute('Target', $url)
      $portfolio.SetAttribute('TargetMode', 'External')
      [void]$relations.DocumentElement.AppendChild($portfolio)
      $relationsChanged = $true
    }
    $id = $portfolio.GetAttribute('Id')
    if ($item.Photo) {
      # Update both DrawingML and VML fallback contact text, without moving shapes.
      $githubLinks = @($document.SelectNodes('//w:hyperlink', $ns) | Where-Object {
        (($_.SelectNodes('.//w:t', $ns) | ForEach-Object { $_.InnerText }) -join '') -eq 'https://github.com/oskaro01'
      })
      if ($githubLinks.Count -ne 2) { throw 'Unexpected photo-CV contact structure.' }
      foreach ($link in $githubLinks) {
        $texts = @($link.SelectNodes('.//w:t', $ns))
        $texts[0].InnerText = 'GitHub'
        for ($index = 1; $index -lt $texts.Count; $index++) { $texts[$index].InnerText = '' }
        $properties = $link.SelectSingleNode('./w:r/w:rPr', $ns)
        $separator = New-Run $document $properties ' | '
        [void]$link.ParentNode.InsertAfter($separator, $link)
        $anchor = $document.CreateElement('w', 'hyperlink', $w)
        [void]$anchor.SetAttribute('id', $r, $id)
        [void]$anchor.SetAttribute('history', $w, '1')
        [void]$anchor.AppendChild((New-Run $document $properties 'Portfolio'))
        [void]$link.ParentNode.InsertAfter($anchor, $separator)
      }
      foreach ($paragraph in $document.SelectNodes('//w:p', $ns)) {
        $textNodes = @($paragraph.SelectNodes('./w:r/w:t', $ns))
        if ((($textNodes | ForEach-Object { $_.InnerText }) -join '') -eq 'GitHub') {
          $textNodes[0].InnerText = 'Profiles'
          for ($index = 1; $index -lt $textNodes.Count; $index++) { $textNodes[$index].InnerText = '' }
        }
      }
      Write-Part $zip 'word/document.xml' $document
    } else {
      $anchor = @($document.SelectNodes('//w:hyperlink', $ns) | Where-Object {
        (($_.SelectNodes('.//w:t', $ns) | ForEach-Object { $_.InnerText }) -join '') -eq 'Portfolio'
      })
      if ($anchor.Count -ne 1) { throw 'Expected one no-photo Portfolio label.' }
      [void]$anchor[0].SetAttribute('id', $r, $id)
      Write-Part $zip 'word/document.xml' $document
    }
    if ($relationsChanged) { Write-Part $zip 'word/_rels/document.xml.rels' $relations }
    $verified = @($document.SelectNodes('//w:hyperlink', $ns) | Where-Object {
      $_.GetAttribute('id', $r) -eq $id -and (($_.SelectNodes('.//w:t', $ns) | ForEach-Object { $_.InnerText }) -join '') -eq 'Portfolio'
    }).Count
    if (-not $verified) { throw 'Portfolio verification failed.' }
  } finally { $zip.Dispose() }
  $readback = [IO.Compression.ZipFile]::OpenRead($target)
  try { $null = Read-Part $readback 'word/document.xml' } finally { $readback.Dispose() }
  if ((Get-FileHash -LiteralPath $source -Algorithm SHA256).Hash -ne $originalHash) { throw 'Source file changed.' }
  $results += [PSCustomObject]@{ Name = $item.Name; Docx = $target; PortfolioAnchors = $verified; SourceUnchanged = $true }
}

if ($ExportPdf) {
  $word = $null
  try {
    $word = New-Object -ComObject Word.Application
    $word.Visible = $false
    $word.DisplayAlerts = 0
    $word.AutomationSecurity = 3
    $word.Options.UpdateLinksAtOpen = $false
    foreach ($item in $results) {
      $doc = $null
      try {
        $doc = $word.Documents.Open($item.Docx, $false, $true, $false)
        $pdf = [IO.Path]::ChangeExtension($item.Docx, '.pdf')
        $doc.ExportAsFixedFormat($pdf, 17)
        $item | Add-Member -NotePropertyName Pdf -NotePropertyValue $pdf
        $item | Add-Member -NotePropertyName PdfBytes -NotePropertyValue (Get-Item -LiteralPath $pdf).Length
      } finally {
        if ($doc) { $doc.Close(0); [void][Runtime.InteropServices.Marshal]::FinalReleaseComObject($doc) }
      }
    }
  } finally {
    if ($word) { $word.Quit(); [void][Runtime.InteropServices.Marshal]::FinalReleaseComObject($word) }
  }
}
$results | ConvertTo-Json -Depth 4
