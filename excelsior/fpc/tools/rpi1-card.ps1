param(
    [Parameter(Mandatory)][string]$Template,
    [Parameter(Mandatory)][string]$Folder,
    [scriptblock]$InstallApps,
    [switch]$GrowXD,
    [string]$Python = 'python'
)

$ErrorActionPreference = 'Stop'
$card = Join-Path $Folder 'sd-partitions.img'
if (-not $InstallApps -and (Test-Path -LiteralPath $card -PathType Leaf)) { return $card }

$sector = 512
$fatStart = 2048
$fatCount = 131072
$xdStart = $fatStart + $fatCount
$cardSize = 128MB

function Read-BootSector([IO.Stream]$Stream) {
    $bytes = [byte[]]::new($sector)
    if ($Stream.Read($bytes, 0, $sector) -ne $sector -or
        $bytes[510] -ne 0x55 -or $bytes[511] -ne 0xaa) {
        throw 'Missing SD boot signature.'
    }
    return ,$bytes
}

function Confirm-SDTemplate([IO.Stream]$Stream) {
    $mbr = Read-BootSector $Stream
    $count = [BitConverter]::ToUInt32($mbr, 474)
    if ($Stream.Length -ne $cardSize -or $mbr[450] -ne 0x06 -or
        [BitConverter]::ToUInt32($mbr, 454) -ne $fatStart -or
        [BitConverter]::ToUInt32($mbr, 458) -ne $fatCount -or
        $mbr[466] -ne 0xda -or [BitConverter]::ToUInt32($mbr, 470) -ne $xdStart -or
        $count -eq 0 -or $count -gt ($cardSize / $sector - $xdStart) -or
        $mbr[482] -ne 0 -or $mbr[498] -ne 0) {
        throw 'Invalid SD template or partition table.'
    }
    return $count * $sector
}

function Confirm-LegacyFat([IO.Stream]$Stream) {
    $bpb = Read-BootSector $Stream
    $cluster = $bpb[13]
    $reserved = [BitConverter]::ToUInt16($bpb, 14)
    $copies = $bpb[16]
    $entries = [BitConverter]::ToUInt16($bpb, 17)
    $fatSize = [BitConverter]::ToUInt16($bpb, 22)
    if ($Stream.Length -ne $fatCount * $sector -or
        [BitConverter]::ToUInt16($bpb, 11) -ne $sector -or
        $cluster -notin 1,2,4,8,16,32,64,128 -or $reserved -eq 0 -or
        $copies -notin 1,2 -or $entries -eq 0 -or $fatSize -eq 0 -or
        [BitConverter]::ToUInt16($bpb, 19) -ne 0 -or
        [BitConverter]::ToUInt32($bpb, 32) -ne $fatCount -or
        [Text.Encoding]::ASCII.GetString($bpb, 54, 8) -cne 'FAT16   ') {
        throw "Invalid FAT16 volume in $legacy."
    }
    $dataSectors = $fatCount - $reserved - $copies * $fatSize - [Math]::Ceiling($entries / 16)
    $clusters = [Math]::Floor($dataSectors / $cluster)
    if ($clusters -lt 4085 -or $clusters -ge 65525 -or ($clusters + 2) * 2 -gt $fatSize * $sector) {
        throw "Invalid cluster count in $legacy."
    }
}

function Confirm-FreeSpace([IO.Stream]$Stream, [int]$Length) {
    $buffer = [byte[]]::new(1MB)
    $zero = [byte[]]::new($buffer.Length)
    while ($Length -gt 0) {
        $n = $Stream.Read($buffer, 0, [Math]::Min($Length, $buffer.Length))
        if ($n -eq 0 -or -not [Linq.Enumerable]::SequenceEqual($buffer, $zero)) {
            throw 'Cannot grow XD1 over nonzero SD data or a short image.'
        }
        $Length -= $n
    }
}

function Update-Programs {
    $session = $card + '.' + [guid]::NewGuid()
    $before = $session + '.dsk'
    $grown = $session + '.grown.dsk'
    $after = $session + '.new.dsk'
    $staged = $session + '.img'
    $backup = $session + '.bak'
    $original = $copy = $null
    try {
        try {
            # Keep writers out until Replace has made the backup.
            $share = [IO.FileShare]::Read -bor [IO.FileShare]::Delete
            $original = [IO.File]::Open($card, 'Open', 'Read', $share)
        } catch [IO.IOException] {
            throw "Cannot update $card. Close QEMU first. $_"
        }
        $size = Confirm-SDTemplate $original
        $original.Position = $xdStart * $sector
        $disk = [byte[]]::new($size)
        $offset = 0
        while ($offset -lt $size) {
            $n = $original.Read($disk, $offset, $size - $offset)
            if ($n -eq 0) { throw 'Short XD1 partition.' }
            $offset += $n
        }
        [IO.File]::WriteAllBytes($before, $disk)
        $inputDisk = $before
        if ($GrowXD -and $size -lt 63MB) {
            # XD1 is the last partition. Refuse to overwrite any other data.
            Confirm-FreeSpace $original (63MB - $size)
            & $Python (Join-Path $PSScriptRoot 'rpi_grow.py') $before $grown
            if ($LASTEXITCODE -ne 0 -or [IO.FileInfo]::new($grown).Length -ne 63MB) {
                throw 'Failed to grow XD1 to 63 MiB.'
            }
            $size = 63MB
            $inputDisk = $grown
        }
        & $InstallApps $inputDisk $after | Out-Host
        if ([IO.FileInfo]::new($after).Length -ne $size) { throw 'XD1 size changed during installation.' }
        $copy = [IO.File]::Open($staged, 'CreateNew', 'Write', 'None')
        $original.Position = 0
        $original.CopyTo($copy)
        if ($inputDisk -eq $grown) {
            $copy.Position = 474
            $copy.Write([BitConverter]::GetBytes([uint32]($size / $sector)), 0, 4)
        }
        $copy.Position = $xdStart * $sector
        $disk = [IO.File]::ReadAllBytes($after)
        $copy.Write($disk, 0, $size)
        $copy.Flush($true)
        $copy.Dispose()
        [IO.File]::Replace($staged, $card, $backup)
        Write-Host "Previous card saved as $backup"
    } finally {
        if ($copy) { $copy.Dispose() }
        if ($original) { $original.Dispose() }
        [IO.File]::Delete($before)
        [IO.File]::Delete($grown)
        [IO.File]::Delete($after)
        [IO.File]::Delete($staged)
    }
}

[IO.Directory]::CreateDirectory($Folder) | Out-Null
if (Test-Path -LiteralPath $card -PathType Leaf) {
    Update-Programs
    return $card
}
$legacy = Join-Path $Folder 'sd-user.img'
$temp = $card + '.' + [guid]::NewGuid()
$source = $old = $output = $null
try {
    $source = [IO.File]::Open($Template, 'Open', 'Read', 'Read')
    $null = Confirm-SDTemplate $source
    if (Test-Path -LiteralPath $legacy) {
        try {
            $old = [IO.File]::Open($legacy, 'Open', 'Read', 'Read')
        } catch [IO.IOException] {
            throw "Cannot open $legacy. Close QEMU before migrating the SD card. $_"
        }
        Confirm-LegacyFat $old
    }
    $output = [IO.File]::Open($temp, 'CreateNew', 'Write', 'None')
    try {
        $source.Position = 0
        $source.CopyTo($output)
        if ($old) {
            $old.Position = 0
            $output.Position = $fatStart * $sector
            $old.CopyTo($output)
            # BPB_HiddSec belongs to the new partition, even for an old superfloppy.
            $output.Position = $fatStart * $sector + 28
            $output.Write([BitConverter]::GetBytes([uint32]$fatStart), 0, 4)
        }
        $output.Flush($true)
    } finally {
        $output.Dispose()
    }
    [IO.File]::Move($temp, $card)
} finally {
    if ($output) { [IO.File]::Delete($temp) }
    if ($old) { $old.Dispose() }
    if ($source) { $source.Dispose() }
}
if ($InstallApps) { Update-Programs }
return $card
