# Generates the srcdoc iframe embed code for SharePoint
# Output: arch-insights-embed.txt — paste this into the SharePoint Embed web part

$html = [System.IO.File]::ReadAllText("$PSScriptRoot\arch-insights-sp.html", [System.Text.Encoding]::UTF8)

# HTML-encode for srcdoc attribute (order matters: & first)
$encoded = $html `
    -replace '&',  '&amp;' `
    -replace '"',  '&quot;' `
    -replace '<',  '&lt;' `
    -replace '>',  '&gt;'

$iframe = @"
<iframe src="https://www.bing.com" srcdoc="$encoded" width="100%" height="880" style="width:100%;height:880px;border:none;" allowfullscreen="true"></iframe>
"@

$out = "$PSScriptRoot\arch-insights-embed.txt"
[System.IO.File]::WriteAllText($out, $iframe, [System.Text.Encoding]::UTF8)

Write-Host "Done. File size: $([math]::Round((Get-Item $out).Length / 1KB, 1)) KB"
Write-Host "Output: $out"
Write-Host ""
Write-Host "Paste the contents of that file into the SharePoint Embed web part."
