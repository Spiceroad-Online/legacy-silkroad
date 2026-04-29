param(
    [string]$RepoRoot = (Resolve-Path (Join-Path $PSScriptRoot "..")).Path,
    [string]$TempRoot = (Join-Path $env:TEMP "legacy-silkroad-upstreams"),
    [switch]$UseCommitSigning
)

$ErrorActionPreference = "Stop"

function Invoke-Git {
    param(
        [string]$WorkingDirectory,
        [string[]]$Arguments
    )

    & git -C $WorkingDirectory @Arguments
    if ($LASTEXITCODE -ne 0) {
        throw "git $($Arguments -join ' ') failed in $WorkingDirectory"
    }
}

function Ensure-GitRemote {
    param(
        [string]$WorkingDirectory,
        [string]$Name,
        [string]$Url
    )

    $currentUrl = & git -C $WorkingDirectory remote get-url $Name 2>$null
    if ($LASTEXITCODE -ne 0) {
        Invoke-Git -WorkingDirectory $WorkingDirectory -Arguments @('remote', 'add', $Name, $Url)
        return
    }

    if ($currentUrl.Trim() -ne $Url) {
        Invoke-Git -WorkingDirectory $WorkingDirectory -Arguments @('remote', 'set-url', $Name, $Url)
    }
}

$null = & git -C $RepoRoot rev-parse --show-toplevel
if ($LASTEXITCODE -ne 0) {
    throw "RepoRoot is not a git repository: $RepoRoot"
}

$porcelain = & git -C $RepoRoot status --porcelain
if ($LASTEXITCODE -ne 0) {
    throw "Unable to inspect repository status in $RepoRoot"
}

if ($porcelain) {
    throw "Working tree must be clean before updating upstream subtrees."
}

$installerRemoteName = 'upstream-sro-installer'
$installerRemoteUrl = 'https://github.com/Komiks8457/SRO_Installer'
$launcherRemoteName = 'upstream-silkroadlauncher'
$launcherRemoteUrl = 'https://github.com/JellyBitz/SilkroadLauncher'
$launcherSplitBranch = 'spiceroad-subtree-split'

$commitConfig = @()
if (-not $UseCommitSigning) {
    $commitConfig = @('-c', 'commit.gpgsign=false')
}

Ensure-GitRemote -WorkingDirectory $RepoRoot -Name $installerRemoteName -Url $installerRemoteUrl
Ensure-GitRemote -WorkingDirectory $RepoRoot -Name $launcherRemoteName -Url $launcherRemoteUrl

Invoke-Git -WorkingDirectory $RepoRoot -Arguments @('fetch', $installerRemoteName, 'master:refs/remotes/upstream-sro-installer/master')
Invoke-Git -WorkingDirectory $RepoRoot -Arguments ($commitConfig + @(
    'subtree',
    'pull',
    '--prefix=InstallerWinForms',
    $installerRemoteName,
    'master',
    '-m',
    'Update InstallerWinForms subtree from upstream SRO_Installer'
))

$null = New-Item -ItemType Directory -Force -Path $TempRoot
$launcherClone = Join-Path $TempRoot 'SilkroadLauncher'

if (Test-Path $launcherClone) {
    Invoke-Git -WorkingDirectory $launcherClone -Arguments @('fetch', 'origin', 'master')
    Invoke-Git -WorkingDirectory $launcherClone -Arguments @('checkout', 'master')
    Invoke-Git -WorkingDirectory $launcherClone -Arguments @('reset', '--hard', 'origin/master')
} else {
    & git clone $launcherRemoteUrl $launcherClone
    if ($LASTEXITCODE -ne 0) {
        throw "git clone failed for $launcherRemoteUrl"
    }
}

$splitOutput = & git -C $launcherClone subtree split --prefix=SilkroadLauncher master
if ($LASTEXITCODE -ne 0) {
    throw "Unable to split SilkroadLauncher/ history in $launcherClone"
}

$splitSha = @($splitOutput | Select-Object -Last 1)[0].Trim()
if (-not $splitSha) {
    throw "Launcher split did not produce a commit SHA."
}

Invoke-Git -WorkingDirectory $launcherClone -Arguments @('branch', '-f', $launcherSplitBranch, $splitSha)
Invoke-Git -WorkingDirectory $RepoRoot -Arguments ($commitConfig + @(
    'subtree',
    'pull',
    '--prefix=LauncherWPF',
    $launcherClone,
    $launcherSplitBranch,
    '-m',
    'Update LauncherWPF subtree from upstream SilkroadLauncher/SilkroadLauncher'
))

Write-Output 'Upstream subtree refresh complete.'