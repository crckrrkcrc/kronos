param([string]$Python = 'python')
$ErrorActionPreference = 'Stop'
$prepare = Join-Path $PSScriptRoot '..\tools\rpi1-card.ps1'
$folder = Join-Path ([IO.Path]::GetTempPath()) ('excelsior-sd-' + [guid]::NewGuid())
$template = Join-Path $folder 'sd.img'
$legacy = Join-Path $folder 'sd-user.img'
$card = Join-Path $folder 'sd-partitions.img'
$start = 1MB
$xd = 65MB

function Set-CardBytes($Path, $Offset, [byte[]]$Bytes) {
    $stream = [IO.File]::OpenWrite($Path)
    try {
        $stream.Position = $Offset
        $stream.Write($Bytes, 0, $Bytes.Length)
    } finally { $stream.Dispose() }
}

function Check-Byte($Path, $Offset, $Expected) {
    $stream = [IO.File]::OpenRead($Path)
    try {
        $stream.Position = $Offset
        if ($stream.ReadByte() -ne $Expected) { throw "Unexpected byte at $Offset in $Path" }
    } finally { $stream.Dispose() }
}

function Expect-Failure($Pattern) {
    try {
        & $prepare $template $folder | Out-Null
        throw 'Migration unexpectedly succeeded'
    } catch {
        if ($_.Exception.Message -notmatch $Pattern) { throw }
    }
    if (Get-ChildItem -LiteralPath $folder -Filter 'sd-partitions.img*') {
        throw 'Failed migration left a user image or a temporary file'
    }
}

[IO.Directory]::CreateDirectory($folder) | Out-Null
try {
    $stream = [IO.File]::Create($template)
    try { $stream.SetLength(128MB) } finally { $stream.Dispose() }
    Set-CardBytes $template 450 @(6,0,0,0, 0,8,0,0, 0,0,2,0)
    Set-CardBytes $template 466 @(0xda,0,0,0, 0,8,2,0, 0x80,0,0,0)
    Set-CardBytes $template 510 @(0x55,0xaa)
    Set-CardBytes $template $xd 0x42
    Set-CardBytes $template ($start + 8192) 0x11
    $templateHash = (Get-FileHash $template).Hash
    if ((& $prepare $template $folder) -ne $card -or (Get-FileHash $card).Hash -ne $templateHash) {
        throw 'Fresh card differs from the template'
    }
    [IO.File]::Delete($card)

    $stream = [IO.File]::Create($legacy)
    try { $stream.SetLength(64MB) } finally { $stream.Dispose() }
    Set-CardBytes $legacy 11 @(0,2,4,4,0,2,0,2)
    Set-CardBytes $legacy 22 @(128,0)
    Set-CardBytes $legacy 32 @(0,0,2,0)
    Set-CardBytes $legacy 54 ([Text.Encoding]::ASCII.GetBytes('FAT16   '))
    Set-CardBytes $legacy 510 @(0x55,0xaa)
    Set-CardBytes $legacy 8192 0x77
    Set-CardBytes $legacy (64MB - 1) 0x88
    $legacyHash = (Get-FileHash $legacy).Hash
    $lock = [IO.File]::Open($legacy, 'Open', 'ReadWrite', 'ReadWrite')
    try { Expect-Failure 'Close QEMU' } finally { $lock.Dispose() }
    Set-CardBytes $template 470 1
    Expect-Failure 'Invalid SD template'
    Set-CardBytes $template 470 0
    Set-CardBytes $legacy 11 1
    Expect-Failure 'Invalid FAT16'
    Set-CardBytes $legacy 11 0
    & $prepare $template $folder | Out-Null
    Check-Byte $card ($start + 29) 8
    Check-Byte $card ($start + 8192) 0x77
    Check-Byte $card ($xd - 1) 0x88
    Check-Byte $card $xd 0x42
    if ((Get-FileHash $template).Hash -ne $templateHash -or (Get-FileHash $legacy).Hash -ne $legacyHash) {
        throw 'Source card modified'
    }
    Set-CardBytes $card ($start + 8192) 0x99
    $lock = [IO.File]::Open($legacy, 'Open', 'ReadWrite', 'None')
    try { & $prepare $template $folder | Out-Null } finally { $lock.Dispose() }
    Check-Byte $card ($start + 8192) 0x99
    $currentHash = (Get-FileHash $card).Hash
    $apply = {
        param($Source, $Target)
        if ([IO.FileInfo]::new($Source).Length -ne 64KB) { throw 'Incorrect XD1 extent' }
        Check-Byte $Source 0 0x42
        [IO.File]::Copy($Source, $Target)
        Set-CardBytes $Target 512 0x45
    }
    $lock = [IO.File]::Open($card, 'Open', 'ReadWrite', 'ReadWrite')
    try {
        & $prepare $template $folder -InstallApps $apply | Out-Null
        throw 'Updated a card held by QEMU'
    } catch {
        if ($_.Exception.Message -notmatch 'Close QEMU') { throw }
    } finally { $lock.Dispose() }
    try {
        & $prepare $template $folder -InstallApps {
            param($Source, $Target)
            [IO.File]::WriteAllBytes($Target, @(0))
        } | Out-Null
        throw 'Accepted a short XD1 partition'
    } catch {
        if ($_.Exception.Message -notmatch 'XD1 size changed') { throw }
    }
    if ((Get-FileHash $card).Hash -ne $currentHash -or
        @(Get-ChildItem -LiteralPath $folder | Where-Object { $_.Name -like 'sd-partitions.img.*' }).Count -ne 0) {
        throw 'A failed update modified the card or left temporary files'
    }
    if ((& $prepare $template $folder -InstallApps $apply) -ne $card) {
        throw 'Incorrect path after update'
    }
    $backup = @(Get-ChildItem -LiteralPath $folder -Filter 'sd-partitions.img.*.bak')
    if ($backup.Count -ne 1 -or (Get-FileHash $backup[0].FullName).Hash -ne $currentHash) {
        throw 'No exact backup of the old card'
    }
    Check-Byte $card ($start + 8192) 0x99
    Check-Byte $card $xd 0x42
    Check-Byte $card ($xd + 512) 0x45
    # Replace the dummy partition in this temporary card with a real XD1.
    $sourceDisk = Join-Path $PSScriptRoot '..\..\xd\xd1.dsk'
    $raw = [IO.File]::ReadAllBytes($sourceDisk)
    Set-CardBytes $card 474 ([BitConverter]::GetBytes([uint32]($raw.Length / 512)))
    Set-CardBytes $card $xd $raw
    Set-CardBytes $card ($xd + 63MB - 1) 0x55
    $occupiedHash = (Get-FileHash $card).Hash
    try {
        & $prepare $template $folder -GrowXD -InstallApps $apply | Out-Null
        throw 'Overwrote SD data after XD1'
    } catch {
        if ($_.Exception.Message -notmatch 'Cannot grow XD1') { throw }
    }
    if ((Get-FileHash $card).Hash -ne $occupiedHash) { throw 'Changed occupied card' }
    Set-CardBytes $card ($xd + 63MB - 1) 0
    $oldHash = (Get-FileHash $card).Hash
    $install = {
        param($Source, $Target)
        if ([IO.FileInfo]::new($Source).Length -ne 63MB) { throw 'Incorrect grown XD1 size' }
        [IO.File]::Copy($Source, $Target)
        Set-CardBytes $Target (63MB - 1) 0x33
    }
    & $prepare $template $folder -GrowXD -Python $Python -InstallApps $install | Out-Null
    $saved = @(Get-ChildItem -LiteralPath $folder -Filter 'sd-partitions.img.*.bak')
    if ($saved.Count -ne 2 -or $oldHash -notin @($saved | ForEach-Object { (Get-FileHash $_.FullName).Hash })) {
        throw 'No exact backup before growing XD1'
    }
    $stream = [IO.File]::OpenRead($card)
    try {
        $reader = [IO.BinaryReader]::new($stream)
        $stream.Position = 474
        if ($reader.ReadUInt32() -ne 63MB / 512) { throw 'Incorrect MBR after growth' }
        $stream.Position = $xd + 4096 + 20
        if ($reader.ReadUInt32() -ne 63MB / 4096) { throw 'Incorrect XD1 block count' }
    } finally { $stream.Dispose() }
    Check-Byte $card ($start + 8192) 0x99
    Check-Byte $card ($xd + 63MB - 1) 0x33
    if ([IO.FileInfo]::new($card).Length -ne 128MB) { throw 'Incorrect SD size after growth' }
    Write-Output 'RPi 1 SD: fresh copy, locked card, invalid MBR/BPB, FAT16 migration, reuse and XD1 growth OK'
} finally {
    [IO.Directory]::Delete($folder, $true)
}
