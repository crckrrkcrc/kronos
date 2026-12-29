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
    [switch]$UpdateApps
)

$ErrorActionPreference = 'Stop'
$profileDir = if ($Bare) { 'QEMURPIA-bare-gui' } else { 'QEMURPIA' }
$target = if ($Bare) { 'rpi1-bare-gui' } else { 'rpi1-gui' }
$build = Join-Path $PSScriptRoot "..\build\rpi1\$profileDir"
$kernel = Join-Path $build 'kernel.qimg'
$sd = Join-Path $build 'sd.img'
foreach ($file in $kernel, $sd) {
    if (-not (Test-Path -LiteralPath $file -PathType Leaf)) {
        throw "Missing $file. Run make -C excelsior/fpc $target first."
    }
}
if (-not $Qemu) {
    $Qemu = Join-Path $PSScriptRoot '..\..\..\..\.tmp\q82\qemu-system-arm.exe'
    if (-not (Test-Path -LiteralPath $Qemu -PathType Leaf)) {
        $command = Get-Command qemu-system-arm.exe -CommandType Application -ErrorAction SilentlyContinue
        if ($command) {
            $Qemu = $command.Source
        }
    }
}
if (-not (Test-Path -LiteralPath $Qemu -PathType Leaf)) {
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
    $prepare = Join-Path $PSScriptRoot 'rpi1-card.ps1'
    if ($UpdateApps) {
        $root = [IO.Path]::GetFullPath((Join-Path $PSScriptRoot '..'))
        $installer = './build/rpi1/install/rpi_install'
        $apps = "./build/rpi1/$profileDir/bin-arm"
        if (-not (Test-Path -LiteralPath (Join-Path $root $installer) -PathType Leaf)) {
            throw 'Run make -C excelsior/fpc rpi1-bare-apps in Ubuntu first.'
        }
        $required = @(
            'pwd','shell','login','version','delay','mem','his','ps','wait','stop','kill','mount','unmount','load'
            'set','unset','su','us','exit','chdir','home','bye','examples','exuserlib'
            'nettest.pas','zero.pas','prg48.pas','rus.pas','dmp.pas','fnt.pas','senv.pas'
            'bad.pas','bad10.pas','chp.pas','chp10.pas','sig.pas','sig10.pas'
            'sk.pas','lrk.pas','excal.pas','abc_t.pas','abc_old_t.pas','lint.pas'
        )
        foreach ($app in $required) {
            if (-not (Test-Path -LiteralPath (Join-Path $root "$apps/$app.cod") -PathType Leaf)) {
                throw "Missing $app.cod. Run make -C excelsior/fpc rpi1-bare-apps in Ubuntu first."
            }
        }
        $card = & $prepare $sd $folder -GrowXD -InstallApps {
            param($Before, $After)
            $source = './drawings/rpi1-bare/' + [IO.Path]::GetFileName($Before)
            $updated = './drawings/rpi1-bare/' + [IO.Path]::GetFileName($After)
            & wsl.exe -d Ubuntu --cd $root --exec $installer $source $updated $apps
            if ($LASTEXITCODE -ne 0) { throw "rpi_install failed ($LASTEXITCODE)." }
        }
    } else {
        if ($Bare -and (Test-Path -LiteralPath (Join-Path $folder 'sd-partitions.img'))) {
            Write-Host 'If /bin/arm/*.cod is missing on an older card, close QEMU and run with -Bare -UpdateApps.'
        }
        $card = & $prepare $sd $folder
    }
}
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
        elseif ($Bare -and $TestWrite) { $options += '--bare-write' }
        elseif (-not $TestGui) { $options += '--' + $checks[0].Substring(4).ToLowerInvariant() }
        if ($TestWrite) { $options += $card }
        & python $test @options $Qemu @vmArgs
    } else {
        & $Qemu @vmArgs
    }
    exit $LASTEXITCODE
} finally {
    if ($testing) { [IO.File]::Delete($card) }
}
