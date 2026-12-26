param(
    [Parameter(Mandatory)][string]$Template,
    [Parameter(Mandatory)][string]$Folder
)

$ErrorActionPreference = 'Stop'
$card = Join-Path $Folder 'sd-partitions.img'
if (Test-Path -LiteralPath $card -PathType Leaf) { return $card }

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
        throw "Invalid SD template $Template. Run make -C excelsior/fpc rpi1-gui."
    }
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

[IO.Directory]::CreateDirectory($Folder) | Out-Null
$legacy = Join-Path $Folder 'sd-user.img'
$temp = $card + '.' + [guid]::NewGuid()
$source = $old = $output = $null
try {
    $source = [IO.File]::Open($Template, 'Open', 'Read', 'Read')
    Confirm-SDTemplate $source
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
return $card
