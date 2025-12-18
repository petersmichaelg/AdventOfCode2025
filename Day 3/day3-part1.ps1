$joltages = $(Get-Content joltages.txt)
# $joltages = $(Get-Content test.txt)
$joltarray = @()
$jolttotal = 0
$testnumbers = @("9","8","7","6","5","4","3","2","1")

foreach ($bank in $joltages) {
    $ja = $null
    $jb = $null
    $bankindex = $joltages.IndexOf($bank)
    write-host "Processing Bank #"$bankindex ": $bank"
    foreach ($i in $testnumbers) {
        if ($bank.IndexOf($i) -ne -1){
            if ($bank.IndexOf($i) -ne 99){
                if ($null -eq $ja){
                    $jaindex = $bank.IndexOf($i)
                    $ja = $bank.Substring($jaindex,1)
                    write-host "Battery 1 is $ja at $jaindex"
                }
            }
        }
    }

    $bstart = $bank.Substring($jaindex + 1)
    Write-host "Checking remaining batteries in: $bstart"
    foreach ($h in $testnumbers) {
        if ($bstart.IndexOf($h) -ne -1){
            if ($null -eq $jb){
                $jbindex = $bstart.IndexOf($h)
                $jb = $bstart.Substring($jbindex,1)
                write-host "Battery 2 is $jb at $jbindex"
            }
        }
    }
    $voltage = $ja+$jb -as [int64]
    Write-host "Voltage is: $voltage"
    Write-host ""
    $joltarray += $voltage
}
Write-host "Array: $joltarray"
Write-host "Count of voltages: " @($joltarray).Count
Write-host ""
$jolttotal = @($joltarray | Measure-Object -sum).Sum
write-host "Total bank voltage: $jolttotal"
