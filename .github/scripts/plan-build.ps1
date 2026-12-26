[CmdletBinding()]
param(
    [Parameter(Mandatory)]
    [ValidateSet('windows.yml', 'android.yml', 'repomix.yml')]
    [string] $Workflow
)

$ErrorActionPreference = 'Stop'

function ConvertTo-SafeSlug([string] $Value, [string] $Fallback) {
    $cleaned = ($Value -replace '[^a-zA-Z0-9._-]+', '-').Trim('-', '.')
    if ([string]::IsNullOrWhiteSpace($cleaned)) { return $Fallback }
    return $cleaned
}

# Load optional project metadata (.github/project.json)
$config = $null
if (Test-Path '.github/project.json' -PathType Leaf) {
    $config = Get-Content -Raw '.github/project.json' | ConvertFrom-Json
}

$repoName = if ($env:GITHUB_REPOSITORY) { $env:GITHUB_REPOSITORY.Split('/')[-1] } else { (Get-Item .).Name }
$projectName = if ($config -and $config.name) { [string]$config.name } else { $repoName }
$projectSlug = ConvertTo-SafeSlug $projectName 'project'

# Path-aware change detection for PRs (pushes already use workflow path filters)
if ($env:GITHUB_EVENT_NAME -eq 'pull_request' -and $Workflow -ne 'repomix.yml') {
    $json = gh api --paginate --slurp "repos/$env:GITHUB_REPOSITORY/pulls/$env:PR_NUMBER/files?per_page=100"
    if ($LASTEXITCODE) { throw 'Could not read the pull request file list.' }
    $files = $json | ConvertFrom-Json -NoEnumerate
    $paths = @(
        foreach ($page in $files) {
            foreach ($file in $page) {
                $file.filename
                if ($file.previous_filename) { $file.previous_filename }
            }
        }
    )

    $component = if ($Workflow -eq 'windows.yml') { 'desktop' } else { 'android' }
    $relevant = $paths | Where-Object {
        $_ -cnotmatch '(^|/)docs/|\.md$' -and (
            $_ -cmatch "^($component|shared|schemas|manifests|build-config)/" -or
            $_ -cmatch '^(manifest|schema)[^/]*\.json$' -or
            $_ -cin @(".github/workflows/$Workflow", '.github/scripts/plan-build.ps1', '.github/project.json', '.gitattributes', 'LICENSE')
        )
    }
    $fileCount = ($files | ForEach-Object { $_.Count } | Measure-Object -Sum).Sum
    $changed = [bool]$relevant -or $fileCount -ge 3000
} else {
    $changed = $true
}

$hasRust = Test-Path 'desktop/native/Cargo.toml' -PathType Leaf
$hasAndroid = Test-Path 'android/build.gradle.kts' -PathType Leaf
$rust = $changed -and $hasRust
$android = $changed -and $hasAndroid

# Dynamic Android metadata
$androidApkName = ''
$androidArtifactPrefix = if ($config -and $config.android -and $config.android.artifactPrefix) {
    ConvertTo-SafeSlug ([string]$config.android.artifactPrefix) "$projectSlug-Android"
} else {
    "$projectSlug-Android"
}
$androidPlatform = if ($config -and $config.android -and $config.android.platform) { [string]$config.android.platform } else { 'android-36' }
$androidBuildTools = if ($config -and $config.android -and $config.android.buildToolsVersion) { [string]$config.android.buildToolsVersion } else { '35.0.0' }
if ($hasAndroid -and (Test-Path 'android/settings.gradle.kts' -PathType Leaf)) {
    $settingsText = Get-Content -Raw 'android/settings.gradle.kts'
    if ($settingsText -match 'rootProject\.name\s*=\s*"([^"]+)"') {
        $androidApkName = $Matches[1]
    }
}
if (-not $androidApkName) { $androidApkName = $projectSlug.ToLowerInvariant() }

# Dynamic Rust binary metadata
$rustBinary = ''
$rustArtifactPrefix = if ($config -and $config.windows -and $config.windows.artifactPrefix) {
    ConvertTo-SafeSlug ([string]$config.windows.artifactPrefix) "$projectSlug-Windows-x64"
} else {
    "$projectSlug-Windows-x64"
}
if ($config -and $config.windows -and $config.windows.binaryName) {
    $rustBinary = [string]$config.windows.binaryName
} elseif ($hasRust) {
    $cargoText = Get-Content -Raw 'desktop/native/Cargo.toml'
    if ($cargoText -match '(?ms)\[\[bin\]\][^\[]*?name\s*=\s*"([^"]+)"') {
        $rustBinary = "$($Matches[1]).exe"
    } elseif ($cargoText -match '(?ms)\[package\][^\[]*?name\s*=\s*"([^"]+)"') {
        $rustBinary = "$($Matches[1]).exe"
    }
}
if (-not $rustBinary) { $rustBinary = "$($projectSlug.ToLowerInvariant()).exe" }
if (-not $rustBinary.EndsWith('.exe', [StringComparison]::OrdinalIgnoreCase)) { $rustBinary = "$rustBinary.exe" }

$repomixStyle = if ($config -and $config.repomix -and $config.repomix.style) { [string]$config.repomix.style } else { 'markdown' }

@(
    "project_slug=$projectSlug"
    "rust=$($rust.ToString().ToLowerInvariant())"
    "android=$($android.ToString().ToLowerInvariant())"
    "has_rust=$($hasRust.ToString().ToLowerInvariant())"
    "has_android=$($hasAndroid.ToString().ToLowerInvariant())"
    "android_apk_name=$androidApkName"
    "android_artifact_prefix=$androidArtifactPrefix"
    "android_platform=$androidPlatform"
    "android_build_tools=$androidBuildTools"
    "rust_binary=$rustBinary"
    "rust_artifact_prefix=$rustArtifactPrefix"
    "repomix_style=$repomixStyle"
) | Out-File -FilePath $env:GITHUB_OUTPUT -Append -Encoding utf8
