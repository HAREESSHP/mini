$ErrorActionPreference = 'Stop'

$projectRoot = Resolve-Path (Join-Path $PSScriptRoot '..')
$webRoot = Join-Path $projectRoot 'WebContent'
$tomcatHome = Join-Path $env:USERPROFILE 'Tools\apache-tomcat-9.0.124'
$deployment = Join-Path $tomcatHome 'webapps\miniproject'
$jdkHome = 'C:\Program Files\Java\jdk1.8.0_112'
$javac = Join-Path $jdkHome 'bin\javac.exe'
$classes = Join-Path $projectRoot 'build\classes'

if (-not (Test-Path $javac)) {
    throw "JDK 8 compiler not found: $javac"
}
if (-not (Test-Path (Join-Path $tomcatHome 'bin\catalina.bat'))) {
    throw "Tomcat 9 not found: $tomcatHome"
}

$sources = Get-ChildItem (Join-Path $projectRoot 'src') -Recurse -Filter '*.java' |
    ForEach-Object { $_.FullName }
if (-not $sources) {
    throw 'No Java sources found under src.'
}

if (Test-Path $classes) {
    Remove-Item -LiteralPath $classes -Recurse -Force
}
New-Item -ItemType Directory -Path $classes -Force | Out-Null
& $javac -encoding UTF-8 -source 1.8 -target 1.8 `
    -cp (Join-Path $webRoot 'WEB-INF\lib\*') -d $classes $sources
if ($LASTEXITCODE -ne 0) {
    throw "Java compilation failed with exit code $LASTEXITCODE."
}

if (-not (Test-Path $deployment)) {
    Copy-Item -LiteralPath $webRoot -Destination $deployment -Recurse
} else {
    Copy-Item -Path (Join-Path $webRoot '*') -Destination $deployment -Recurse -Force
}

$deployedClasses = Join-Path $deployment 'WEB-INF\classes'
if (Test-Path $deployedClasses) {
    Remove-Item -LiteralPath $deployedClasses -Recurse -Force
}
New-Item -ItemType Directory -Path $deployedClasses -Force | Out-Null
Copy-Item -Path (Join-Path $classes '*') -Destination $deployedClasses -Recurse -Force

Write-Output "Built with JDK 8 and deployed to $deployment"
