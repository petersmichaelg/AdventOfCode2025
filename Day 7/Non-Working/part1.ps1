[System.Collections.ArrayList]$matrix = @()
[System.Collections.ArrayList]$tempmatrix = @()

foreach ($line in Get-Content test.txt) {
# foreach ($line in Get-Content beams.txt) {
    $matrix.Add($line)>$null
}

$iteration = 1
$global:splitcount = 0

$rows = $matrix.count -1
$columns = $matrix[0].length - 1

while ($iteration -lt $rows){
    $iteration += 1
    for($i=1; $i -le $rows; $i++){
        foreach ($line in $matrix[$i]){
            $temprowstring = $null
            for($p=0; $p -le $columns; $p++){
                foreach ($colnum in $line[$p]) {
                    if ($p -eq 0){
                        if ($matrix[$i-1][$p] -eq "." -AND $matrix[$i-1][$p+1] -eq "."){
                            $temprowstring += "."
                        }
                        elseif ($matrix[$i-1][$p] -eq "|"){
                            $temprowstring += "|"
                        }
                        elseif ($matrix[$i-1][$p+1] -eq "|" -AND $matrix[$i][$p+1] -eq "^"){
                            $temprowstring += "|"
                        }
                        else {
                            $temprowstring += "."
                        }
                    } elseif ($p -eq $columns) {
                        if ($matrix[$i-1][$p-1] -eq "." -AND $matrix[$i-1][$p] -eq "."){
                            $temprowstring += "."
                        }
                        elseif ($matrix[$i-1][$p] -eq "|"){
                            $temprowstring += "|"
                        }
                        elseif ($matrix[$i-1][$p-1] -eq "|" -AND $matrix[$i][$p-1] -eq "^"){
                            $temprowstring += "|"
                        }
                        else { 
                            $temprowstring += "."
                        }
                    } else {
                        if ($matrix[$i][$p] -eq "^"){
                            $temprowstring += "^"
                            if ($matrix[$i-1][$p] -eq "|"){
                                if ($matrix[$i-1][$p-1] -ne "|" -OR $matrix[$i-1][$p+1] -ne "|") {
                                    if ($matrix[$i][$p-2] -ne "^" -AND $matrix[$i-1][$p-1] -ne "|" -AND $matrix[$i-1][$p+1] -ne "|" -AND $matrix[$i][$p+2] -ne "^") {
                                        $global:splitcount += 2
                                    }
                                    elseif ($matrix[$i-1][$p-2] -ne "|" -AND $matrix[$i][$p-2] -eq "^" -AND $matrix[$i-1][$p-1] -ne "|" -AND $matrix[$i][$p-1] -eq "|" -AND ($matrix[$i-1][$p+1] -eq "|" -OR ($matrix[$i+1][$p+2] -eq "|" -AND $matrix[$i][$p+2] -eq "^"))){
                                        $global:splitcount += 1
                                    }
                                    elseif ($matrix[$i-1][$p-1] -eq "|" -AND $matrix[$i][$p-1] -eq "|" -AND $matrix[$i-1][$p+1] -ne "|" -AND $matrix[$i][$p+2] -ne "^") {
                                        $global:splitcount += 1
                                    }
                                    elseif ($matrix[$i-1][$p-1] -eq "|" -AND $matrix[$i][$p-1] -eq "|" -AND $matrix[$i-1][$p+1] -ne "|" -AND $matrix[$i][$p+2] -eq "^" -AND $matrix[$i-1][$p+2] -ne "|") {
                                        $global:splitcount += 1
                                    }
                                }      
                            }
                        }
                        elseif ($matrix[$i][$p] -eq "|"){
                            $temprowstring += "|"
                        }
                        elseif ($matrix[$i][$p] -eq "."){
                            if ($matrix[$i-1][$p] -eq "S"){
                                $temprowstring += "|"
                            }
                            elseif ($matrix[$i-1][$p] -eq "|"){
                                $temprowstring += "|"
                            }
                            elseif ($matrix[$i-1][$p] -eq "^"){
                                $temprowstring += "."
                            }
                            elseif ($matrix[$i-1][$p+1] -eq "|" -AND $matrix[$i][$p+1] -eq "^"){
                                $temprowstring += "|"
                                # if ($matrix[$i-1][$p] -eq "."){
                                #     $splitcount += 1
                                # # } elseif ($matrix[$i-1][$p] -eq "." -AND $matrix[$i][$p-1] -ne "^") {
                                # } elseif ($matrix[$i-1][$p] -eq "|") {
                                #     $splitcount += 0         
                                # }
                            }
                            elseif ($matrix[$i-1][$p-1] -eq "|" -AND $matrix[$i][$p-1] -eq "^"){
                                $temprowstring += "|"
                                # if ($matrix[$i-1][$p] -eq "."){
                                #     $splitcount += 0
                                # # } elseif ($matrix[$i-1][$p] -eq "." -AND $matrix[$i][$p+1] -ne "^"){
                                # } elseif ($matrix[$i-1][$p] -eq "|") {
                                #     $splitcount += 0
                                # }
                            }
                            else {$temprowstring += "."}
                        }
                    }   
                }  
            }
        # Write-host "Update Row: $temprowstring"
        # write-host "Row Length: "$temprowstring.Length
        $tempmatrix.Add($temprowstring)>$null  
        }   
    }
    Write-host "Iteration: $iteration,  Split count: $global:splitcount"
    # write-host "Temp Matrix"
    $tempmatrix
    write-host ""
    $matrix.Clear()
    $matrix = $tempmatrix | ForEach-Object { , $_}
    $tempmatrix.Clear() 
}
Write-host ""
# $matrix
Write-host ""
Write-host "Total Beam Splits: $global:splitcount"