param(
    [string]$Qemu,
    [switch]$TestGui,
    [switch]$TestCad,
    [switch]$TestApps,
    [switch]$TestEditor,
    [switch]$TestGraphics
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
$checks = @('TestGui', 'TestCad', 'TestApps', 'TestEditor', 'TestGraphics' |
    Where-Object { $PSBoundParameters[$_] })
if ($checks.Count -gt 1) { throw 'Choose only one test mode.' }
$testing = $checks.Count -eq 1
if ($testing) {
    $card = Join-Path ([IO.Path]::GetTempPath()) ("excelsior-" + [guid]::NewGuid() + ".img")
    [IO.File]::Copy($sd, $card)
} else {
    $folder = Join-Path $PSScriptRoot '..\drawings\rpi1'
    [IO.Directory]::CreateDirectory($folder) | Out-Null
    $card = Join-Path $folder 'sd-user.img'
    if (-not (Test-Path -LiteralPath $card -PathType Leaf)) {
        $temp = $card + '.' + [guid]::NewGuid()
        try {
            [IO.File]::Copy($sd, $temp)
            [IO.File]::Move($temp, $card)
        } finally {
            [IO.File]::Delete($temp)
        }
    }
}
try {
    $drive = 'if=sd,format=raw,file=' + $card.Replace(',', ',,')
    $display = if ($testing -and -not $TestGui) { 'none' } else { 'gtk' }
    $vmArgs = @(
        '-M', 'raspi1ap', '-kernel', $kernel, '-display', $display,
        '-device', 'usb-kbd', '-device', 'usb-mouse', '-serial', 'none',
        '-monitor', 'none', '-drive', $drive, '-icount', 'shift=4,sleep=off'
    )
    if ($testing) {
        $test = Join-Path $PSScriptRoot '..\tests\test_rpi1_gui.py'
        $options = @()
        if (-not $TestGui) { $options += '--' + $checks[0].Substring(4).ToLowerInvariant() }
        & python $test @options $Qemu @vmArgs
    } else {
        & $Qemu @vmArgs
    }
    exit $LASTEXITCODE
} finally {
    if ($testing) { [IO.File]::Delete($card) }
}
