param(
    [string]$Qemu,
    [switch]$TestGui
)

$ErrorActionPreference = 'Stop'
$build = Join-Path $PSScriptRoot '..\build\rpi1\QEMURPIA'
$kernel = Join-Path $build 'kernel.qimg'
$sd = Join-Path $build 'sd.img'
foreach ($file in $kernel, $sd) {
    if (-not (Test-Path -LiteralPath $file -PathType Leaf)) {
        throw "Missing $file. Run make -C excelsior/fpc rpi1-gui first."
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
$drive = 'if=sd,format=raw,file=' + $sd.Replace(',', ',,') + ',snapshot=on'
$vmArgs = @(
    '-M', 'raspi1ap', '-kernel', $kernel, '-display', 'gtk',
    '-device', 'usb-kbd', '-device', 'usb-mouse', '-serial', 'none',
    '-monitor', 'none', '-drive', $drive, '-icount', 'shift=4,sleep=off'
)
if ($TestGui) {
    & python (Join-Path $PSScriptRoot '..\tests\test_rpi1_gui.py') $Qemu @vmArgs
} else {
    & $Qemu @vmArgs
}
exit $LASTEXITCODE
