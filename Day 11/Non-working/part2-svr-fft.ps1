[System.Collections.Hashtable]$devices = @{}

$devicelist = Get-Content devices.txt

foreach ($device in $devicelist){
    $name, $paths = $device.Split(":")
    $devices.Add($name, $paths)
}

$startkey = "fft"
$global:pathcount = 0
function Find-Paths-Out {
    param (
        [string]$startkey
    )
    $upkeyslist = $devices.Keys | Where-Object { $devices[$_] -like "*$startkey*" }
    write-host $upkeyslist
    $end = $upkeyslist.Count -1

    for($i=0; $i -le $end; $i++){
        $single = $upkeyslist[$i]
        if ($single -ne "svr"){
            Write-host "Processing step: "$single
            Find-Paths-Out -startkey $single
        } elseif ($single -eq "svr"){
            $global:pathcount += 1
            write-host "Added path..."
            write-host ""
        }
    }
    return
}

Write-host "Processing step: svr"
Find-Paths-Out -startkey $startkey
write-host ""
write-host "Total paths: "$global:pathcount