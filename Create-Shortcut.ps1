param([string]$JavaHome)

$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

if (-not [Environment]::Is64BitOperatingSystem) { throw 'This release requires Windows x64.' }
$osArchitecture = $env:PROCESSOR_ARCHITEW6432
if (-not $osArchitecture) { $osArchitecture = $env:PROCESSOR_ARCHITECTURE }
if ($osArchitecture -ne 'AMD64') { throw 'This release requires Windows x64 (AMD64).' }
$appJar = Join-Path $PSScriptRoot 'CodeFeel-AI-Office.jar'
$javafx = Join-Path $PSScriptRoot 'lib\javafx'
$gson = Join-Path $PSScriptRoot 'lib\gson-2.11.0.jar'
foreach ($requiredFile in @($appJar,$gson,
        (Join-Path $javafx 'javafx-base-17.0.17-win.jar'),
        (Join-Path $javafx 'javafx-graphics-17.0.17-win.jar'),
        (Join-Path $javafx 'javafx-controls-17.0.17-win.jar'))) {
    if (-not (Test-Path -LiteralPath $requiredFile -PathType Leaf)) {
        throw "Extract the complete release ZIP first. Do not run from inside the ZIP. Missing: $requiredFile"
    }
}
# Find a runtime on THIS PC, including installations not registered in PATH.
$candidates = New-Object 'System.Collections.Generic.List[string]'
if ($JavaHome) {
    $candidates.Add((Join-Path $JavaHome 'bin\java.exe'))
} else {
    if ($env:JAVA_HOME) { $candidates.Add((Join-Path $env:JAVA_HOME 'bin\java.exe')) }
    foreach ($command in @(Get-Command java.exe -CommandType Application -All -ErrorAction SilentlyContinue)) {
        $candidates.Add($command.Source)
    }
    foreach ($command in @(Get-Command javaw.exe -CommandType Application -All -ErrorAction SilentlyContinue)) {
        $candidates.Add((Join-Path (Split-Path -Parent $command.Source) 'java.exe'))
    }
    foreach ($programRoot in @($env:ProgramW6432, $env:ProgramFiles) | Where-Object { $_ } | Select-Object -Unique) {
        foreach ($vendor in @('Eclipse Adoptium', 'Java', 'Microsoft', 'Amazon Corretto', 'Zulu', 'BellSoft', 'Semeru')) {
            $vendorRoot = Join-Path $programRoot $vendor
            if (Test-Path -LiteralPath $vendorRoot -PathType Container) {
                foreach ($runtime in Get-ChildItem -LiteralPath $vendorRoot -Directory -ErrorAction SilentlyContinue) {
                    $candidates.Add((Join-Path $runtime.FullName 'bin\java.exe'))
                }
            }
        }
    }
}
$javawPath = $null
foreach ($candidate in @($candidates | Select-Object -Unique)) {
    if (-not (Test-Path -LiteralPath $candidate -PathType Leaf)) { continue }
    $probe = New-Object System.Diagnostics.Process
    try {
        $probe.StartInfo.FileName = $candidate
        $probe.StartInfo.Arguments = '-XshowSettings:properties -version'
        $probe.StartInfo.UseShellExecute = $false
        $probe.StartInfo.CreateNoWindow = $true
        $probe.StartInfo.RedirectStandardOutput = $true
        $probe.StartInfo.RedirectStandardError = $true
        [void]$probe.Start()
        $stdout = $probe.StandardOutput.ReadToEndAsync()
        $stderr = $probe.StandardError.ReadToEndAsync()
        if (-not $probe.WaitForExit(10000)) { $probe.Kill(); continue }
        $details = $stdout.Result + "`n" + $stderr.Result
        if ($probe.ExitCode -ne 0) { continue }
        $versionMatch = [regex]::Match($details, '(?m)^\s*java\.specification\.version\s*=\s*(\d+)\s*$')
        $archMatch = [regex]::Match($details, '(?m)^\s*os\.arch\s*=\s*(amd64|x86_64)\s*$')
        $homeMatch = [regex]::Match($details, '(?m)^\s*java\.home\s*=\s*(.+?)\s*$')
        if (-not $versionMatch.Success -or [int]$versionMatch.Groups[1].Value -lt 17 -or
            -not $archMatch.Success -or -not $homeMatch.Success) { continue }
        $resolvedJavaw = Join-Path $homeMatch.Groups[1].Value 'bin\javaw.exe'
        if (Test-Path -LiteralPath $resolvedJavaw -PathType Leaf) { $javawPath = $resolvedJavaw; break }
    } catch {
        # A broken/old runtime must not hide another usable installation.
    } finally { $probe.Dispose() }
}
if (-not $javawPath) {
    throw 'Java 17+ (Windows x64) was not found. Install an x64 JDK/JRE, then run this file again. For a custom location: powershell -NoProfile -ExecutionPolicy Bypass -File .\Create-Shortcut.ps1 -JavaHome "C:\path\to\jdk"'
}
$cache = Join-Path ([Environment]::GetFolderPath('LocalApplicationData')) 'CodeFeel\javafx-cache'
$shortcutPath = Join-Path $PSScriptRoot 'CodeFeel AI Office.lnk'
$shell = New-Object -ComObject WScript.Shell
$shortcut = $shell.CreateShortcut($shortcutPath)
$shortcut.TargetPath = $javawPath
$shortcut.Arguments = '"-Djavafx.cachedir=' + $cache + '" "-Dcodefeel.projectDir=' + $PSScriptRoot + '" --module-path "' + $javafx + '" --add-modules javafx.controls -cp "' + $appJar + ';' + $gson + '" com.codefeel.CodeFeelApp'
$shortcut.WorkingDirectory = $PSScriptRoot
$shortcut.IconLocation = $javawPath + ',0'
$shortcut.Description = 'CodeFeel AI Office - launch without a console window'
$shortcut.WindowStyle = 1
$shortcut.Save()
Write-Host "Created: $shortcutPath"
Write-Host "Java: $javawPath"
Write-Host 'Double-click CodeFeel AI Office.lnk to start the app without a console window.'
