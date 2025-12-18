[System.Collections.ArrayList]$problems = @()
[System.Collections.ArrayList]$problemsclean = @()
[System.Collections.ArrayList]$subtotals = @()

$content = Get-Content math.txt

foreach ($line in $content) {
    # write-host $temp
    # $problems.Add($temp)>$null
    $problems.Add($line)>$null
}
$row0 = @()
$row1 = @()
$row2 = @()
$row3 = @()
$row4 = @()

$row0string = $problems[0].ToString()
$row1string = $problems[1].ToString()
$row2string = $problems[2].ToString()
$row3string = $problems[3].ToString()
$row4string = $problems[4].ToString()
foreach ($num in -split $row0string){
    $row0 += $num.Trim()
}
foreach ($num in -split $row1string){
    $row1 += $num.Trim()
}
foreach ($num in -split $row2string){
    $row2 += $num.Trim()
}
foreach ($num in -split $row3string){
    $row3 += $num.Trim()
}
foreach ($num in -split $row4string){
    $row4 += $num.Trim()
}
$problemsclean.Add($row0)>$null
$problemsclean.Add($row1)>$null
$problemsclean.Add($row2)>$null
$problemsclean.Add($row3)>$null


# write-host $problemsclean[0][3]
# write-host $problemsclean[1][3]
# write-host $problemsclean[2][3]
# write-host $problemsclean[3][3]
# write-host $row4[3]

[int64]$subtotal = 0
$rows = $problems.count -1
$rownum = $problems.count -2
$columns = $row0.length -1
$signs = $row4

for ($col=0; $col -le $columns; $col++){
    [int64]$subtotal = 0
    if ($signs[$col] -eq "*"){
        [int64]$subtotal = 1
        for ($row=0; $row -le $rownum; $row++){
            [int64]$subtotal *= [int64]$problemsclean[$row][$col]
        }
    } elseif ($signs[$col] -eq "+"){
        for ($row=0; $row -le $rownum; $row++){
            [int64]$subtotal += [int64]$problemsclean[$row][$col]
        }
    }
    $subtotals.Add($subtotal)>$null
}
write-host "Subtotals: " $subtotals
Write-Host ""

[int64]$total = @($subtotals | Measure-Object -sum).Sum
Write-Host "Total: " $total