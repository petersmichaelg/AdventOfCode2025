[System.Collections.ArrayList]$problems = @()
[System.Collections.ArrayList]$subtotals = @()

$content = Get-Content math.txt

foreach ($line in $content) {
    # write-host $temp
    # $problems.Add($temp)>$null
    $problems.Add($line)>$null
}

$row0string = $problems[0].ToString()
$row1string = $problems[1].ToString()
$row2string = $problems[2].ToString()
$row3string = $problems[3].ToString()
$row4string = $problems[4].ToString()
$addindex = @()
$timesindex = @()
$columns = $row0string.length -1

function Get-IndexOfAll {
    param (
        [string]$String,
        [string]$SearchString
    )
    $IndexList = [System.Collections.Generic.List[int]]::new()
    $Index = $String.IndexOf($SearchString)
    while($Index -ne -1){
        $IndexList.Add($Index)
        $Index = $String.IndexOf($SearchString,$Index+1)
    }
    return $IndexList
}

$addindex = Get-IndexOfAll -String $row4string -SearchString "+" -as [int]
$timesindex = Get-IndexOfAll -String $row4string -SearchString "*" -as [int]
$operator = $addindex + $timesindex | Sort-Object

# write-host "Operator length: "$operator.count
# write-host $row0string.Length - 1
# write-host $columns
# write-host $problemsclean[2][3]
# write-host $problemsclean[3][3]
# write-host $row4[3]
foreach ($eq in $operator) {
    write-host "Processing equation at index $eq"
    $components = @()
    $subtotal = 0
    $probsize = 0
    $eqindex = $operator.IndexOf($eq)
    write-host "EQIndex + 1: "$operator[$eqindex+1]
    if ($operator[$eqindex+1] -ne $null){
        [int]$probsize = $operator[$eqindex+1] - $operator[$eqindex] - 2
        write-host "Problem size: $probsize"
        for($col=$($operator[$eqindex]+$probsize); $col -gt $operator[$eqindex]-1; $col--){
            write-host "Gathering digits in Column "$col
            Write-Host $row0string[$col] + $row1string[$col] + $row2string[$col] + $row3string[$col]
            $components += $row0string[$col] + $row1string[$col] + $row2string[$col] + $row3string[$col]
        }
        Write-Host "Problem components: "$components
    }  else {
        [int]$probsize = $columns - $operator[$eqindex]
        write-host "End Problem size: $probsize"
        for($col=$($operator[$eqindex]+$probsize); $col -gt $operator[$eqindex]-1; $col--){
            write-host "Gathering digits in Column "$col
            Write-Host $row0string[$col] + $row1string[$col] + $row2string[$col] + $row3string[$col]
            $components += $row0string[$col] + $row1string[$col] + $row2string[$col] + $row3string[$col]
        }
        Write-Host "Problem components: "$components
    }

    if ($row4string[$eq] -eq "+"){
        foreach ($c in $components){
            $subtotal += $c
        }
        write-host "Subtotal: " $subtotal
    } elseif ($row4string[$eq] -eq "*") {
        $subtotal = 1
        foreach ($c in $components){
            $subtotal *= $c
        }
        write-host "Subtotal: " $subtotal
    }
    $subtotals.Add($subtotal)>$null
    write-host ""
}

[int64]$total = @($subtotals | Measure-Object -sum).Sum
Write-Host "Total: " $total