[System.Collections.Generic.List[string]]$tiles = @()
[System.Collections.Generic.List[object]]$sizes = @{}

$tilelist = Get-Content tiles.txt
foreach ($tile in $tilelist){
    $tiles.Add($tile)
}
$tilecount = $tiles.Count - 1
Write-Host "Tile Count: "$tilecount
function Get-Area {
    param (
        [string]$tile1,
        [string]$tile2
    )
    [Int64]$x1, [Int64]$y1 = $tile1.Split(",")
    [Int64]$x2, [Int64]$y2 = $tile2.Split(",")
    if ($x1 -gt $x2){
        $length = ($x1 - $x2) + 1
    } elseif ($x1 -lt $x2){
        $length = ($x2 - $x1) +1
    } else {
        $length = 1
    }
    if ($y1 -gt $y2){
        $height = ($y1 - $y2) + 1
    } elseif ($y1 -lt $y2){
        $height = ($y2 - $y1) + 1
    } else {
        $height = 1
    }
    # Write-Host "Tile1: "$tile1
    # Write-Host "Tile2: "$tile2
    # write-host "Length: "$length
    # Write-Host "Height: "$height

    [int64]$area = $length * $height

    # Write-Host "Area:   "$area
    # write-host ""
    return $area
}

foreach($tile in $tiles){
    [Int64]$x1, [Int64]$y1 = $tile1.Split(",")
    for($i=0; $i -le $tilecount; $i++){
        [Int64]$x2, [Int64]$y2 = $tiles[$i].Split(",")
        $newtile = 
    }
}

foreach ($tile in $tileset){
    # Write-Host "Processing $tile..."
    [int64]$largest = 0
    $farthesttile = $null
    for($i=0; $i -le $tilesetcount; $i++){
        [int64]$area = Get-Area -tile1 $tile -tile2 $tiles[$i]
        if ($area -eq 0){}
        elseif ($largest -eq 0){
            $largest = $area
        }
        elseif ($area -gt $largest){
            $largest = $area
            $farthesttile = $tileset[$i]
        }
    }
    $tilemax = [PSCustomObject]@{
        PointA = $tile
        PointB = $farthesttile
        Area = $largest
    }
    $sizes.Add($tilemax)
}

write-host "Tile sizes: "
$sizes | Sort-Object -Property Area -Descending