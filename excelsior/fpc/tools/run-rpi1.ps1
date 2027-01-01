param(
    [string]$Qemu,
    [switch]$ICount,
    [switch]$TestGui,
    [switch]$TestCad,
    [switch]$TestApps,
    [switch]$TestEditor,
    [switch]$TestGraphics,
    [switch]$TestWrite,
    [switch]$Bare,
    [switch]$UpdateApps,
    [switch]$UpdateOnly,
    [string]$Python = 'python',
    [ValidateSet('QEMURPIA', 'QEMURPIA-bare-gui', 'windows-bare-gui')]
    [string]$Profile,
    [string]$CardFolder
)

$ErrorActionPreference = 'Stop'
$profileDir = if ($Profile) { $Profile } elseif ($Bare) { 'QEMURPIA-bare-gui' } else { 'QEMURPIA' }
if (($profileDir -ne 'QEMURPIA') -ne $Bare.IsPresent) { throw 'Choose the matching -Bare profile.' }
if ($UpdateOnly -and -not $UpdateApps) { throw 'Use -UpdateOnly with -Bare -UpdateApps.' }
$target = if ($Bare) { 'rpi1-bare-gui' } else { 'rpi1-gui' }
$build = Join-Path $PSScriptRoot "..\build\rpi1\$profileDir"
$kernel = Join-Path $build 'kernel.qimg'
$sd = Join-Path $build 'sd.img'
$buildHint = if ($profileDir -eq 'windows-bare-gui') { 'python tools/build_windows.py arm' }
             else { "make $target" }
foreach ($file in $kernel, $sd) {
    if (-not (Test-Path -LiteralPath $file -PathType Leaf)) {
        throw "Missing $file. Run $buildHint from excelsior/fpc first."
    }
}
if (-not $UpdateOnly -and -not $Qemu) {
    $Qemu = Join-Path $PSScriptRoot '..\..\..\..\.tmp\q82\qemu-system-arm.exe'
    if (-not (Test-Path -LiteralPath $Qemu -PathType Leaf)) {
        $command = Get-Command qemu-system-arm.exe -CommandType Application -ErrorAction SilentlyContinue
        if ($command) {
            $Qemu = $command.Source
        }
    }
}
if (-not $UpdateOnly -and -not (Test-Path -LiteralPath $Qemu -PathType Leaf)) {
    throw 'Specify -Qemu with the path to qemu-system-arm.exe.'
}
$checks = @('TestGui', 'TestCad', 'TestApps', 'TestEditor', 'TestGraphics', 'TestWrite' |
    Where-Object { $PSBoundParameters[$_] })
if ($checks.Count -gt 1) { throw 'Choose only one test mode.' }
$testing = $checks.Count -eq 1
if ($UpdateApps -and (-not $Bare -or $testing)) {
    throw 'Use -UpdateApps with -Bare and no test switch.'
}
if ($testing) {
    $card = Join-Path ([IO.Path]::GetTempPath()) ("excelsior-" + [guid]::NewGuid() + ".img")
    [IO.File]::Copy($sd, $card)
} else {
    $folder = if ($Bare) { Join-Path $PSScriptRoot '..\drawings\rpi1-bare' }
              else { Join-Path $PSScriptRoot '..\drawings\rpi1' }
    if ($CardFolder) { $folder = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($CardFolder) }
    $prepare = Join-Path $PSScriptRoot 'rpi1-card.ps1'
    if ($UpdateApps) {
        $installer = Join-Path $PSScriptRoot '..\build\windows\rpi_install\rpi_install.exe'
        $apps = Join-Path $build 'bin-arm'
        if (-not (Test-Path -LiteralPath $installer -PathType Leaf)) {
            throw 'Run python tools/build_windows.py arm from excelsior/fpc first.'
        }
        $required = @(
            'pwd','shell','login','version','delay','mem','his','ps','wait','stop','kill','mount','unmount','load'
            'set','unset','su','us','exit','chdir','home','bye','examples','bcad','ld.81','wm.789','abc.839'
            'nettest.pas','zero.pas','prg48.pas','rus.pas','dmp.pas','fnt.pas','senv.pas'
            'bad.pas','bad10.pas','chp.pas','chp10.pas','sig.pas','sig10.pas'
            'sk.pas','lrk.pas','excal.pas','abc_t.pas','abc_old_t.pas','lint.pas'
        )
        foreach ($app in $required) {
            if (-not (Test-Path -LiteralPath (Join-Path $apps "$app.cod") -PathType Leaf)) {
                throw "Missing $app.cod. Run $buildHint from excelsior/fpc first."
            }
        }
        $card = & $prepare $sd $folder -GrowXD -Python $Python -InstallApps {
            param($Before, $After)
            & $installer $Before $After $apps
            if ($LASTEXITCODE -ne 0) { throw "rpi_install failed ($LASTEXITCODE)." }
        }
    } else {
        if ($Bare -and (Test-Path -LiteralPath (Join-Path $folder 'sd-partitions.img'))) {
            Write-Host "If /bin/arm/*.cod is missing, close QEMU and run with -Bare -Profile $profileDir -CardFolder `"$folder`" -UpdateApps."
        }
        $card = & $prepare $sd $folder
    }
}
if ($UpdateOnly) { return $card }
try {
    $drive = 'if=sd,format=raw,file=' + $card.Replace(',', ',,')
    $display = if ($testing -and -not $TestGui) { 'none' } else { 'gtk' }
    $vmArgs = @(
        '-M', 'raspi1ap', '-kernel', $kernel, '-display', $display,
        '-device', 'usb-kbd', '-device', 'usb-mouse', '-serial', 'none',
        '-monitor', 'none', '-drive', $drive
    )
    # The thread-context build has no C2 interrupt to recover a missed compare.
    if ($ICount -or (Test-Path -LiteralPath "$kernel.icount" -PathType Leaf)) {
        $vmArgs += @('-icount', 'shift=4,sleep=off')
    }
    if ($testing) {
        $test = Join-Path $PSScriptRoot '..\tests\test_rpi1_gui.py'
        $options = @()
        if ($Bare -and $TestCad) { $options += '--bare-cad' }
        elseif ($Bare -and $TestEditor) { $options += '--bare-editor' }
        elseif ($Bare -and $TestWrite) { $options += '--bare-write' }
        elseif ($Bare -and $TestGraphics) { $options += '--bare-graphics' }
        elseif (-not $TestGui) { $options += '--' + $checks[0].Substring(4).ToLowerInvariant() }
        if ($TestWrite -or ($Bare -and $TestGraphics)) { $options += $card }
        & $Python $test @options $Qemu @vmArgs
    } else {
        & $Qemu @vmArgs
    }
    exit $LASTEXITCODE
} finally {
    if ($testing) { [IO.File]::Delete($card) }
}
