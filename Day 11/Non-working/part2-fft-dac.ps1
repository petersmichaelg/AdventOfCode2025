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
    $end = $devices[$startkey].Count -1
    # write-host "$startkey member count: "$end
    if ($devices[$startkey] -notcontains "dac"){
        for($i=0; $i -le $end; $i++){
            $single = $devices[$startkey][$i]
            if ($single -ne "dac"){
                # Write-host "Processing step: "$single
                Find-Paths-Out -startkey $single
            } elseif ($single -eq "dac"){
                $global:pathcount += 1
                write-host "Added path..."
                write-host ""
            }
        }
    } elseif ($devices[$startkey] -contains "dac"){
        $global:pathcount += 1
        write-host "Added path..."
        write-host ""
    }
    return
}

Write-host "Processing step: fft"
Find-Paths-Out -startkey $startkey
write-host ""
write-host "Total paths: "$global:pathcount