$ErrorActionPreference = 'Stop'

$projectRoot = Resolve-Path (Join-Path $PSScriptRoot '..')
$envFile = Join-Path $projectRoot '.env'
if (Test-Path $envFile) {
    foreach ($line in Get-Content -LiteralPath $envFile) {
        if ([string]::IsNullOrWhiteSpace($line) -or $line.TrimStart().StartsWith('#')) {
            continue
        }
        if ($line -notmatch '^\s*(MONGODB_URI|MONGODB_DATABASE)\s*=\s*(.*?)\s*$') {
            throw "Invalid .env entry. Only MONGODB_URI and MONGODB_DATABASE are supported."
        }
        $name = $Matches[1]
        $value = $Matches[2]
        if ($value.Length -ge 2 -and (($value.StartsWith('"') -and $value.EndsWith('"')) -or ($value.StartsWith("'") -and $value.EndsWith("'")))) {
            $value = $value.Substring(1, $value.Length - 2)
        }
        [Environment]::SetEnvironmentVariable($name, $value, 'Process')
    }
}
if ([string]::IsNullOrWhiteSpace($env:MONGODB_URI)) {
    throw "MongoDB Atlas is not configured. Copy .env.example to .env and set MONGODB_URI using your new Atlas password."
}
$mongoUri = $env:MONGODB_URI.Trim()
if ($mongoUri.Length -ge 2 -and (($mongoUri.StartsWith('"') -and $mongoUri.EndsWith('"')) -or ($mongoUri.StartsWith("'") -and $mongoUri.EndsWith("'")))) {
    $mongoUri = $mongoUri.Substring(1, $mongoUri.Length - 2).Trim()
}
if (-not ($mongoUri.StartsWith('mongodb://') -or $mongoUri.StartsWith('mongodb+srv://'))) {
    throw "Invalid MONGODB_URI in .env. Paste only the Atlas URI after MONGODB_URI=; it must start with mongodb+srv:// or mongodb://. Do not include MONGODB_URI= twice or add explanatory text."
}
if ($mongoUri.Contains('<') -or $mongoUri.Contains('>')) {
    throw "MONGODB_URI still contains template placeholders. Replace the database-user, password, and cluster-host placeholders with the values from MongoDB Atlas."
}
$env:MONGODB_URI = $mongoUri

& (Join-Path $PSScriptRoot 'deploy.ps1')
if ($LASTEXITCODE -ne 0) {
    throw "Build and deployment failed with exit code $LASTEXITCODE."
}

$tomcatHome = Join-Path $env:USERPROFILE 'Tools\apache-tomcat-9.0.124'
$catalina = Join-Path $tomcatHome 'bin\catalina.bat'
if (-not (Test-Path $catalina)) {
    throw "Tomcat 9 not found: $tomcatHome"
}

$tomcatJavaHome = 'C:\Program Files\Java\jdk-23'
if (-not (Test-Path (Join-Path $tomcatJavaHome 'bin\java.exe'))) {
    throw "Updated Java runtime not found: $tomcatJavaHome"
}
$env:JAVA_HOME = $tomcatJavaHome
$env:JRE_HOME = $tomcatJavaHome
$env:CATALINA_HOME = $tomcatHome
$env:CATALINA_BASE = $tomcatHome

$appUrl = 'http://localhost:8080/miniproject/'
Write-Output ''
Write-Output '============================================================'
Write-Output "PROJECT LINK: $appUrl"
Write-Output 'Open this link after Tomcat reports that the server has started.'
Write-Output 'Keep this terminal open while using the app; press Ctrl+C to stop Tomcat.'
Write-Output '============================================================'

Write-Output 'Starting Tomcat 9 in this task terminal. Keep the terminal open; press Ctrl+C to stop the server.'
& $catalina run
if ($LASTEXITCODE -ne 0) {
    throw "Tomcat stopped with exit code $LASTEXITCODE. Check Tomcat logs under $tomcatHome\logs."
}
