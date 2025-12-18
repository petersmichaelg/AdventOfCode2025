[System.Collections.Hashtable]$devices = @{}
[System.Collections.Generic.List[string]]$path = @()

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

$startkey = "fft"
$global:pathcount = 0
$global:hitdac = 0
function Find-Paths-Out {
    param (
        [string]$startkey
    )
    $end = $devices[$startkey].Count -1
    # write-host "$startkey member count: "$end
    for($i=0; $i -le $end; $i++){
        $single = $devices[$startkey][$i]
        if ($single -ne "out"){
            if ($path -notcontains $single){
                    $path.Add($single)
                    Write-host "Processing path: "$path
                    if ($path -contains "dac"){$global:hitdac = 1}
                    # if ($path -contains "fft"){$global:hitfft = 1}
                    Find-Paths-Out -startkey $single
                    $pathsize = $path.Count
                    $startindex = $pathsize - 1
                    $path.RemoveRange($startindex, 1)
                    # $global:hitdac = 0
                    $global:hitdac = 0  
                # } elseif ($path -contains $single){
                #     write-host "Loop detected...aborting"
                #     # write-host ""
                }
            } elseif ($single -eq "out"){
                if ($global:hitdac -eq 1){
                    $global:pathcount += 1
                    write-host "Added path..."
                    write-host "Path: "$path
                    write-host ""
                    # $path.Clear()
                    # $trimmedpath = $path.RemoveRange($pathsize, 2)
                    # Write-Host "Trimmed Path: "$trimmedpath
                } else {
                    # write-host "No hit on path"
                    # $trimmedpath = $path.RemoveRange($pathsize, -2)
                    # Write-Host "Trimmed Path: "$trimmedpath
                }
        }
    }
    return
}

Write-host "Processing step: fft"
Find-Paths-Out -startkey $startkey
write-host ""
write-host "Total paths: "$global:pathcount