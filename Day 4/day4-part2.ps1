[System.Collections.ArrayList]$matrix = @()
[System.Collections.ArrayList]$tempmatrix = @()

# foreach ($line in Get-Content test.txt) {
foreach ($line in Get-Content rolls.txt) {
    $matrix.Add($line)>$null
}

# $tempmatrix = $matrix | ForEach-Object { , $_}
$iteration = 0
$movablerolls = @()
$rollstoaccess = $null
$rows = $($matrix.count - 1)
$columns = $($matrix[0].length - 1)

while ($rollstoaccess -ne 0){
    $iteration = $iteration + 1
    $rollstoaccess = 0
    # $matrix[2][2], $matrix[2][3], $matrix[2][4]
    # $matrix[3][2], $matrix[3][3], $matrix[3][4]
    # $matrix[4][2], $matrix[4][3], $matrix[4][4]

    for($i=0; $i -le $rows; $i++){
        foreach ($line in $matrix[$i]){
            $temprowstring = $null
            # $indices = @()
            # $dotindices= @()
            if ($i -eq 0){
                $rowcheck = @(0,1)
            } elseif ($i -eq $rows){
                $rowcheck = @(-1,0)
            }
            else {$rowcheck = @(-1,0,1)}
            Write-host "Target Row: $line"
            for($p=0; $p -le $columns; $P++){
                foreach ($colnum in $line[$p]) {
                    if ($p -eq 0){
                        $columncheck = @(0,1)
                    } elseif ($p -eq $columns) {
                        $columncheck = @(-1,0)
                    } else {$columncheck = @(-1,0,1)}
                    if ($colnum -eq ".") {
                        $temprowstring += "."
                        # $tempmatrix[$i].Add(".")>$null
                    } else {
                        # write-host "Testing roll at Row $i Column $p. Value is $colnum"
                        $rollcount = 0
                        foreach ($r in $rowcheck){
                            foreach ($c in $columncheck){
                                    if ($matrix[$i+$r][$p+$c] -eq "@") {
                                        $rollcount = $rollcount + 1
                                    }
                            }
                        }   
                        $rollcount = $rollcount - 1
                        if ($rollcount -lt 4){
                            $rollstoaccess = $rollstoaccess + 1
                            $temprowstring += "."
                        } else {
                            $temprowstring += "@"
                        }
                    }
                }
            }
            Write-host "Update Row: $temprowstring"
            $tempmatrix.Add($temprowstring)>$null
        }
        write-host "Row $i movable rolls count: $rollstoaccess"
    }
    $movablerolls += $rollstoaccess -as [int64]
    Write-host "Iteration: $iteration,  Roll count: $rollstoaccess"
    # write-host "Temp Matrix"
    # write-host $tempmatrix
    write-host ""
    $matrix.Clear()
    $matrix = $tempmatrix | ForEach-Object { , $_}
    $tempmatrix.Clear()
}

[int64]$rollstotal = @($movablerolls | Measure-Object -sum).Sum
Write-host ""
Write-host "Total accessbile rolls: $rollstotal"