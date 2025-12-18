$code = 0
$combination = $(Get-Content combinations.txt)
$lastnum = 50
$newnum = 0

foreach ($number in $combination) {
    $dir = $number.Substring(0,1)
    $count = $number.Substring(1)
    $intcount = $count -as [int]
    if ($intcount -gt 100) {
            $count = $count.Substring($count.Length - 2) -as [int]
    }
    if ($dir -eq "R") {
        $newnum = $lastnum + $count
        if ($newnum -gt 99) {
            $newnum = $newnum - 100
        }
        if ($newnum -eq 0) {
            $code = $code + 1
        }
        $lastnum = $newnum 
    } elseif ($dir -eq "L") {
        $newnum = $lastnum - $count
        if ($newnum -lt 0) {
            $newnum = $newnum + 100
        }
        if ($newnum -eq 0) {
            $code = $code + 1
        }
        $lastnum = $newnum 
    }
}

Write-Host "The password is $code"
