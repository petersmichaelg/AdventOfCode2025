
[System.Collections.Generic.List[string]]$Boxes = @()
[System.Collections.Generic.List[object]]$Circuits = @()

$boxlist = Get-Content boxes.txt
foreach ($box in $boxlist){
    $Boxes.Add($box)
}


$boxcount = $Boxes.Count - 1
function Get-Distance {
    param (
        [string]$Box1,
        [string]$Box2
    )
    # write-host "Box1: " $Box1
    $x1, $y1, $z1 = $Box1.Split(",")
    # write-host "X1: "$x1 "Y1: "$y1 "Z1: "$z1
    # write-host "Box2: " $Box2
    $x2, $y2, $z2 = $Box2.Split(",")
    # write-host "X2: "$x2 "Y2: "$y2 "Z2: "$z2
    [Int64]$x = ($x2 - $x1)*($x2 - $x1)
    [Int64]$y = ($y2 - $y1)*($y2 - $y1)
    [Int64]$z = ($z2 - $z1)*($z2 - $z1)

    # write-host "X: "$x "Y: "$y "Z: "$z
    $squaresum = $x+$y+$z
    $distance = [Math]::Sqrt($squaresum)

    return $distance
}
# write-host "Box Count: "$boxcount

foreach ($box in $Boxes){
    Write-Host "Processing $box..."
    [decimal]$shortest = 0
    $closestbox = $null

    for($i=0; $i -le $boxcount; $i++){
        [decimal]$measure = Get-Distance -Box1 $box -Box2 $Boxes[$i]
        if ($measure -eq 0){}
        elseif ($shortest -eq 0){
            $shortest = $measure
        }
        elseif ($measure -lt $shortest){
            $shortest = $measure
            $closestbox = $Boxes[$i]
        }
    }
    $circuitcheck = $Circuits | Where-Object { $_.Members -ccontains $closestbox}
    if ($null -eq $circuitcheck){
        write-host "Adding new circuit..."
        # write-host "Distance is "$shortest
        $count = 0
        $listname = "Circuit-$box"
        $entry = @{}
        $entry.Add($listname)
        $entry.Add($count, @{'Members' = [System.Collections.Generic.List[object]]::new() })
        $rowTemplate = [pscustomobject]@{Box = $closestbox}
        $entry.Members.Add($rowTemplate)
     
        $Circuits.Add($entry)
        $count += 1
        # $Circuits.$listname
        # write-host ""
    } elseif ($null -ne $circuitcheck){
        write-host "Circuit Check Value: "$circuitcheck
        $listname = $Circuits.GetEnumerator() | Where-Object { $_.Members -ccontains $closestbox}
        write-host "Adding to existing $listname..."
        $rowTemplate = [pscustomobject]@{Box = $box}

        $Circuits.$listname.Members.Add($rowTemplate)
        # $Circuits[$listname] | Select-Object -Property Members | Add-Member NoteProperties @{Box = $closestbox; Distance = $shortest} -TypeName Members
        write-host ""
    }
    # foreach ($i in $($listname | Sort-Object -Property distance)){
    #     write-host "Box"$i.name
    #     write-host "Distance:"$i.distance
    # }
    # write-host ""
}
$Circuits
# $Circuits | Sort-Object -Property {$_.Members.Distance}
# $Circuits | Sort-Object -Property {$_.Members} -Descending | Select-Object -First 3
# $Circuits.Count

# foreach ($listname in $Circuits){
#     write-host "Circuit: "$listname
#     write-host "Connections"
    
#     $distance = $listname[0,1]
#     for($i=0; $i -le $listname.Count; $i++){
#         Write-Host "Circuit: "$listname[$i,0]
#         write-host "Distance: "$listname[$i,1]
#     }
#     write-host ""
# }



# foreach ($circuit in $Circuits){
#     foreach ($box in $Boxes){
#     write-host "Checking circuit $circuit..."
#     if ($circuit -contains $box) {
#         write-host "Original box found in $circuit"
#         write-host "Adding new memeber $closestbox"
#         write-host ""
#         $circuit.Add($closestbox)
#     } 
#     else {
#         write-host "Original box not found. Creating new pair."
#         # $Circuits[$box].Add($closestbox)
#         Write-Host "New circuit created" $Circuits[$box]
#         Write-Host "Member added: "$closestbox
#         write-host ""
#     }
# }
# write-host ""
# write-host "Circuits collections: " $Circuits.Count | Sort-Object $_ -Descending