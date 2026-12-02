$BaseUrl = "https://soham-saha.github.io"

$Root = (Get-Location).Path.TrimEnd('\', '/')

$Extensions = @(".html", ".htm", ".pdf", ".tex", ".txt", ".csv")

# Paths to exclude, relative to $Root.
# Wildcards (*) are supported.
$ExcludedPaths = @(
    "books/*"
)

$Files = Get-ChildItem -Path $Root -File -Recurse |
    Where-Object {
        $Relative = $_.FullName.Substring(
            $Root.Length
        ).TrimStart('\', '/').Replace('\', '/')

        $Excluded = $false

        foreach ($Pattern in $ExcludedPaths) {
            if ($Relative -like $Pattern) {
                $Excluded = $true
                break
            }
        }

        ($_.Extension -in $Extensions) -and (-not $Excluded)
    }

$Settings = [System.Xml.XmlWriterSettings]::new()
$Settings.Indent = $true
$Settings.Encoding = [System.Text.UTF8Encoding]::new($false)

$Output = Join-Path $Root "sitemap.xml"
$Writer = [System.Xml.XmlWriter]::Create($Output, $Settings)

try {
    $Writer.WriteStartDocument()
    $Writer.WriteStartElement(
        "urlset",
        "http://www.sitemaps.org/schemas/sitemap/0.9"
    )

    foreach ($File in $Files) {
        # Get path relative to the current directory.
        $Relative = $File.FullName.Substring(
            $Root.Length
        ).TrimStart('\', '/')

        # URL-encode each path segment separately.
        $Encoded = (
            $Relative -split '[\\/]' |
            ForEach-Object {
                [System.Uri]::EscapeDataString($_)
            }
        ) -join '/'

        $Url = "$BaseUrl/$Encoded"

        $Writer.WriteStartElement("url")
        $Writer.WriteElementString("loc", $Url)
        $Writer.WriteEndElement()
    }

    $Writer.WriteEndElement()
    $Writer.WriteEndDocument()
}
finally {
    $Writer.Dispose()
}

Write-Host "Generated $Output ($($Files.Count) URLs)"