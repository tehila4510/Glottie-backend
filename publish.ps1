# Builds one folder with the API and the React app, ready to upload to a .NET host.
param([string]$Out = (Join-Path $PSScriptRoot "publish"))
$ErrorActionPreference = "Stop"
$frontend = Join-Path $PSScriptRoot "..\ReactProject\my-react-app"

# The site and the API share one address, so the browser calls /api
Push-Location $frontend
try {
    $env:VITE_API_URL = "/api"
    npm run build
    if ($LASTEXITCODE -ne 0) { throw "React build failed" }
} finally {
    Remove-Item Env:\VITE_API_URL -ErrorAction SilentlyContinue
    Pop-Location
}

dotnet publish (Join-Path $PSScriptRoot "MyProject\MyProject.csproj") -c Release -o $Out
if ($LASTEXITCODE -ne 0) { throw ".NET publish failed" }

New-Item -ItemType Directory -Force (Join-Path $Out "wwwroot") | Out-Null
Copy-Item (Join-Path $frontend "dist\*") (Join-Path $Out "wwwroot") -Recurse -Force

# Do not upload the secrets from the local appsettings.json
Set-Content (Join-Path $Out "appsettings.json") -Encoding ascii -Value '{ "AllowedHosts": "*" }'

# Created once; fill in the two placeholders before uploading
$settings = Join-Path $Out "appsettings.Production.json"
if (-not (Test-Path $settings)) {
    $bytes = New-Object byte[] 48
    [Security.Cryptography.RandomNumberGenerator]::Create().GetBytes($bytes)
    [ordered]@{
        ConnectionStrings = @{ DefaultConnection = "PASTE_DATABASE_CONNECTION_STRING" }
        Jwt               = @{ Key = [Convert]::ToBase64String($bytes) }
        GeminiSettings    = @{ ApiKey = "PASTE_GEMINI_API_KEY" }
    } | ConvertTo-Json | Set-Content $settings -Encoding ascii
}
Write-Host "Ready: $Out"

# Small zips for hosts where large uploads fail: upload each one and Unzip it into the site root.
# Every run gets its own folder. The zips contain the secrets, so do not share or commit them.
Add-Type -AssemblyName System.IO.Compression, System.IO.Compression.FileSystem
$parts = Join-Path $PSScriptRoot ("..\upload-parts\" + (Get-Date -Format "yyyy-MM-dd_HH-mm-ss"))
$parts = (New-Item -ItemType Directory -Force $parts).FullName
$root = (Resolve-Path $Out).Path
$number = 0
$size = 0
$zip = $null
foreach ($file in Get-ChildItem $root -Recurse -File | Sort-Object FullName) {
    if (-not $zip -or ($size + $file.Length) -gt 5MB) {
        if ($zip) { $zip.Dispose() }
        $number++
        $size = 0
        $zip = [IO.Compression.ZipFile]::Open((Join-Path $parts ("part{0:D2}.zip" -f $number)), "Create")
    }
    $name = $file.FullName.Substring($root.Length + 1).Replace("\", "/")
    [void][IO.Compression.ZipFileExtensions]::CreateEntryFromFile($zip, $file.FullName, $name, "Optimal")
    $size += $file.Length
}
if ($zip) { $zip.Dispose() }
Write-Host "Upload $number zip files from: $parts"
