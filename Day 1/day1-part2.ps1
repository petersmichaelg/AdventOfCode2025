$code = 0
$combination = $(Get-Content combinations.txt)
$lastnum = 50
$newnum = 0
$jumpcount = 0

foreach ($number in $combination) {
    Write-Host "Processing $number"
    Write-Host "Last Number on Dial: $lastnum"
    $dir = $number.Substring(0,1)
    $count = $number.Substring(1)
    $intcount = $count -as [int]
    if ($intcount -ge 100) {
            $jumpcount = [math]::Floor($intcount / 100)
            write-host "Jump count for $count is $jumpcount"
            $count = $count.Substring($count.Length - 2) -as [int]
            write-host "Remaining Count: $count"
            $code = $code + $jumpcount
    }
    if ($dir -eq "R") {
        $newnum = $lastnum + $count
        Write-Host "R New Number: $newnum"
        if ($lastnum -eq 0) {
            write-host "No problem"
        }
        elseif ($newnum -gt 99) {
            $newnum = $newnum - 100
            Write-Host "Adjusted R number: $newnum"
            $code = $code + 1
        }
        elseif ($newnum -eq 0) {
            $code = $code + 1
        }
    } elseif ($dir -eq "L") {
        $newnum = $lastnum - $count
        Write-Host "L New Number: $newnum"        
        if ($lastnum -eq 0) {
            write-host "No problem"
            $newnum = $newnum + 100
            Write-Host "Adjusted L number: $newnum"
        }
        elseif ($newnum -lt 0) {
            $newnum = $newnum + 100
            Write-Host "Adjusted L number: $newnum"
            $code = $code + 1    
        }
        elseif ($newnum -eq 0) {
            $code = $code + 1
        }
    }
    $lastnum = $newnum
    write-host "Current code: $code"
    Write-Host ""
}

Write-Host "The password is $code"
