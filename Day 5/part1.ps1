$ingredients = Get-Content ingredients.txt
$ranges = @()
$testers = New-Object System.Collections.ArrayList
$temptesters = New-Object System.Collections.ArrayList
$freshcount = 0

foreach ($line in $ingredients) {
    if ($line.Contains("-")){
        $ranges += $line
    } elseif ($line -ne "") {
        $testers.Add([int64]$line) | Out-Null
    } else {}
}

foreach ($range in $ranges) {
    [int64]$a, [int64]$b = $range.Split("-")
        foreach ($item in $testers) {
            # write-host "Checking $item in $a to $b"
            if ($item -ge $a -AND $item -le $b){
                $freshcount += 1
                write-host "Hit! Removing $item"
            } else {
                $temptesters.Add($item)>$null    
            }
        }
    $testers.Clear()    
    $testers = $temptesters | ForEach-Object { , $_}
    $temptesters.Clear()
    # }
}

Write-host "Total Fresh Items: $freshcount"