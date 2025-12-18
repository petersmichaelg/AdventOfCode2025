$rawids = $(Get-content ids.txt)
$ids = @($rawids.Split(","))
$badarray = @()
$badidtotal = 0
$badid =0
$value = 0
$match = @(2,3,5,7)

foreach ($idrange in $ids) {
    Write-host "Processing range: $idrange"
    $start = $idrange.Split("-")[0]
    # Write-host "Start value: $start"
    $end = $idrange.Split("-")[1]
    # Write-Host "End value: $end"
    for ($value=[int64]$start; $value -le [int64]$end; $value=$value + 1) {
        # write-host "Value: $value"
        $valuestring = $value.ToString()
        # Write-host "Value String: $valuestring"
        # write-host "Length: " + $valuestring.length
        $badid = 0
        foreach ($i in $match) {
            if ($valuestring.length % $i -eq 0) {
                $pattern = $valuestring.Substring(0,($valuestring.length / $i))
                # Write-Host "Pattern: $pattern"
                $badid = $pattern*$i -as [int64]
                if ($badid -eq $value){
                    if ($badid -le $end) {
                        write-host "Detected Bad ID: $badid"
                        $badarray += $badid
                    }
                }
            }
        # Write-Host ""
        }
    }
    Write-host ""   
}
$badidtotal = ($badarray | Select-Object -Unique | Measure-Object -sum).Sum

write-host "Cumulative total for Bad IDs: $badidtotal"