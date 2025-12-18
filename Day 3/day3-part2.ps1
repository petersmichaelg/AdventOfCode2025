$joltages = $(Get-Content joltages.txt)
# $joltages = $(Get-Content test.txt)
$joltarray = @()
$jolttotal = 0
$testnumbers = @("9","8","7","6","5","4","3","2","1")
$batteries = @("12","11","10","9","8","7","6","5","4","3","2","1")

foreach ($bank in $joltages) {
    $voltage = $null
    $bankbattvalue = @()
    for ($i=0; $i -le 12; $i++){
        $bankbattvalue += $null
    }
    $bankindex = $joltages.IndexOf($bank)
    write-host "Processing Bank #"$bankindex ": $bank"
    foreach ($b in $batteries){
        foreach ($i in $testnumbers) {
            if ($bank.IndexOf($i) -ne -1){
                if ($bank.IndexOf($i) -le $($bank.length - $b)){
                    if ($null -eq $bankbattvalue[$b]){
                        $jbindex = $bank.IndexOf($i)
                        $bankbattvalue[$b] = $bank.Substring($jbindex,1)
                        write-host "Battery $b is" $bankbattvalue[$b] "at"$jbindex
                        $bank = $bank.Substring($jbindex + 1)
                    }
                }
            }
        }
    }

    foreach ($b in $batteries){
        $voltage +=$bankbattvalue[$b]
    }
   
    Write-host "Voltage is: $voltage"
    Write-host ""
    $joltarray += $voltage -as [int64]
}
Write-host "Array: $joltarray"
Write-host "Count of voltages: " @($joltarray).Count
Write-host ""
[int64]$jolttotal = @($joltarray | Measure-Object -sum).Sum
write-host "Total bank voltage: $jolttotal"
