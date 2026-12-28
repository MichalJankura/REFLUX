<#
  Vytvorí odkazy na Windows pluginy pomocou NTFS junctions.

  Flutter na to bežne používa symlinky, ktoré vyžadujú zapnutý Windows
  Developer Mode. Junctions fungujú bez neho a Flutter ich akceptuje, pokiaľ
  ukazujú na správny cieľ. Skript spusti po každej zmene pluginov
  v pubspec.yaml (po `flutter pub get`).
#>
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$deps = Get-Content (Join-Path $root '.flutter-plugins-dependencies') -Raw | ConvertFrom-Json
$dir = Join-Path $root 'windows\flutter\ephemeral\.plugin_symlinks'
New-Item -ItemType Directory -Force $dir | Out-Null
foreach ($plugin in $deps.plugins.windows) {
  $link = Join-Path $dir $plugin.name
  $target = $plugin.path.Replace('\\', '\').TrimEnd('\')
  if (Test-Path $link) {
    if ((Get-Item $link -Force).Target -eq $target) { continue }
    [System.IO.Directory]::Delete($link)   # zmaže iba odkaz, nie cieľ
  }
  New-Item -ItemType Junction -Path $link -Target $target | Out-Null
  Write-Output "linked $($plugin.name)"
}
