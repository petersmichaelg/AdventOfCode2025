[System.Collections.Hashtable]$devices = @{}

$devicelist = Get-Content devices.txt

foreach ($device in $devicelist){
    $name, $paths = $device.Split(":")
    $membersraw = $paths.ToString().Trim()
    $members = @($membersraw.Split(" "))
    $item = [System.Collections.Generic.List[string]]::new()
    foreach ($member in $members){
        if ($member -eq $null){} else {
        $item.Add($member)
        }
    }
    $devices.Add($name, $item)
}

$startkey = "you"
$global:pathcount = 0
function Find-Paths-Out {
    param (
        [string]$startkey
    )
    $end = $devices[$startkey].Count -1
    write-host "$startkey member count: "$end
    for($i=0; $i -le $end; $i++){
        $single = $devices[$startkey][$i]
        if ($single -ne "out"){
            Write-host "Processing step: "$single
            Find-Paths-Out -startkey $single
        } elseif ($single -eq "out"){
            $global:pathcount += 1
            write-host "Added path..."
            write-host ""
        }
    }
    return $global:pathcount
}

Write-host "Processing step: you"
Find-Paths-Out -startkey $startkey
write-host ""
write-host "Total paths: "$global:pathcount