param(
    [string]$MinecraftDir = (Join-Path $env:APPDATA '.minecraft'),
    [string]$JdkBin = (Split-Path (Get-Command javac.exe -ErrorAction Stop).Source)
)
$ErrorActionPreference = 'Stop'
$properties = @{}
Get-Content -LiteralPath (Join-Path $PSScriptRoot 'gradle.properties') | Where-Object { $_ -match '^[^#=]+=' } | ForEach-Object {
    $parts = $_ -split '=', 2
    $properties[$parts[0].Trim()] = $parts[1].Trim()
}
$version = $properties.minecraft_version
$loaderVersion = $properties.loader_version
$build = Join-Path $PSScriptRoot 'build'
$stage = Join-Path $build ('stage-' + [guid]::NewGuid().ToString('N'))
$libs = Join-Path $build 'libs'
$null = New-Item -ItemType Directory -Force -Path $stage, $libs
$mc = Join-Path $MinecraftDir "versions/$version/$version.jar"
$manifest = Get-Content -Raw -LiteralPath (Join-Path $MinecraftDir "versions/$version/$version.json") | ConvertFrom-Json
$loader = Get-Content -Raw -LiteralPath (Join-Path $MinecraftDir "versions/fabric-loader-$loaderVersion-$version/fabric-loader-$loaderVersion-$version.json") | ConvertFrom-Json
$classpath = @($mc)
foreach ($library in $manifest.libraries) {
    if ($library.downloads.artifact.path) {
        $file = Join-Path $MinecraftDir ("libraries/" + $library.downloads.artifact.path)
        if (Test-Path -LiteralPath $file) { $classpath += $file }
    }
}
foreach ($library in $loader.libraries) {
    $group, $artifact, $revision = $library.name.Split(':')
    $classpath += Join-Path $MinecraftDir ("libraries/" + $group.Replace('.', '/') + "/$artifact/$revision/$artifact-$revision.jar")
}
foreach ($file in $classpath) {
    if (!(Test-Path -LiteralPath $file)) { throw "Missing installed dependency: $file" }
}
function Quote-Arg([string]$Value) { return '"' + $Value.Replace('\', '/') + '"' }
$argsFile = Join-Path $build ('javac-' + [guid]::NewGuid().ToString('N') + '.args')
$argsLines = @('-encoding', 'UTF-8', '--release', '25', '-proc:none', '-classpath', (Quote-Arg ($classpath -join ';')), '-d', (Quote-Arg $stage))
$argsLines += Get-ChildItem -LiteralPath (Join-Path $PSScriptRoot 'src/main/java') -Recurse -Filter '*.java' | ForEach-Object { Quote-Arg $_.FullName }
[IO.File]::WriteAllLines($argsFile, [string[]]$argsLines, [Text.UTF8Encoding]::new($false))
& (Join-Path $JdkBin 'javac.exe') "@$argsFile"
if ($LASTEXITCODE -ne 0) { throw "javac failed ($LASTEXITCODE)" }
Copy-Item -Path (Join-Path $PSScriptRoot 'src/main/resources/*') -Destination $stage -Recurse -Force
$metaPath = Join-Path $stage 'fabric.mod.json'
$meta = [IO.File]::ReadAllText($metaPath)
$release = $properties.mod_version + '+' + $version
$meta = $meta.Replace('${version}', $release).Replace('${minecraft_version}', $version).Replace('${loader_version}', $loaderVersion)
if ($meta.Contains('${')) { throw 'Unexpanded metadata placeholder' }
$null = $meta | ConvertFrom-Json
[IO.File]::WriteAllText($metaPath, $meta, [Text.UTF8Encoding]::new($false))
$jarPath = Join-Path $libs ($properties.archives_base_name + '-' + $release + '.jar')
& (Join-Path $JdkBin 'jar.exe') --create --file $jarPath -C $stage .
if ($LASTEXITCODE -ne 0) { throw "jar failed ($LASTEXITCODE)" }
Get-Item -LiteralPath $jarPath
