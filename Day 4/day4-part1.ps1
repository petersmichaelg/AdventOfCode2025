[System.Collections.ArrayList]$matrix = @()

# foreach ($line in Get-Content test.txt) {
foreach ($line in Get-Content rolls.txt) {
    $matrix.Add($line)>$null
}

$rollstoaccess = $null
$rows = $($matrix.count - 1)
$columns = $($matrix[0].length - 1)

for($i=0; $i -le $rows; $i++){
    foreach ($line in $matrix[$i]){
        if ($i -eq 0){
            $rowcheck = @(0,1)
        } elseif ($i -eq $rows){
            $rowcheck = @(-1,0)
        }
        else {$rowcheck = @(-1,0,1)}
        # Write-host "Target Row: $line"
        for($p=0; $p -le $columns; $P++){
            foreach ($colnum in $line[$p]) {
                if ($p -eq 0){
                    $columncheck = @(0,1)
                } elseif ($p -eq $columns) {
                    $columncheck = @(-1,0)
                } else {$columncheck = @(-1,0,1)}
                if ($colnum -eq ".") {
                } else {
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
                    }
                }
            }
        }
    }
}

Write-host ""
Write-host "Total accessbile rolls: $rollstoaccess"