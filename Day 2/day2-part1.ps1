$rawids = $(Get-content ids.txt)
$ids = @($rawids.Split(","))
$badidtotal = 0
$badid =0
$value = 0

foreach ($idrange in $ids) {
    Write-host "Processing range: $idrange"
    $start = $idrange.Split("-")[0]
    # Write-host "Start value: $start"
    $end = $idrange.Split("-")[1]
    # Write-Host "End value: $end"
    if ($start.Length -eq $end.Length) {
        if ($end.length % 2 -ne 0) {
            Write-Host "Range $idrange is odd numbered and should have no pattern match."
            # Write-host ""
        }
        else {
            for ($value=[int64]$start; $value -le [int64]$end; $value=$value + 1) {
            # write-host "Value: $value"
            $valuestring = $value.ToString()
            # Write-host "Value String: $valuestring"
            # write-host "Length: " + $valuestring.length
            $badid = 0
            if ($valuestring.length % 2 -eq 0) {
                $pattern = $valuestring.Substring(0,($valuestring.length / 2))
                # Write-Host "Pattern: $pattern"
                $badid = $pattern+$pattern -as [int64]
                # Write-Host "BadID candidate: $badid"
                if ($badid -eq $value){
                    if ($badid -le $end) {
                        write-host "Detected Bad ID: $badid"
                        $badidtotal = $badidtotal + $badid
                    }
                }
            }
            # Write-Host ""
        }
        Write-Host "Bad ID Subtotal: $badidtotal"
        Write-host ""   
        }
    } 
    else {
        for ($value=[int64]$start; $value -le [int64]$end; $value=$value + 1) {
            # write-host "Value: $value"
            $valuestring = $value.ToString()
            # Write-host "Value String: $valuestring"
            # write-host "Length: " + $valuestring.length
            $badid = 0
            if ($valuestring.length % 2 -eq 0) {
                $pattern = $valuestring.Substring(0,($valuestring.length / 2))
                # Write-Host "Pattern: $pattern"
                $badid = $pattern+$pattern -as [int64]
                # Write-Host "BadID candidate: $badid"
                if ($badid -eq $value){
                    if ($badid -le $end) {
                        write-host "Detected Bad ID: $badid"
                        $badidtotal = $badidtotal + $badid
                    }
                }
            }
            # Write-Host ""
        }
        Write-Host "Bad ID Subtotal: $badidtotal"    
        Write-host ""
    }
}

write-host "Cumulative total for Bad IDs: $badidtotal"