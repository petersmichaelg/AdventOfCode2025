$ingredients = Get-Content ingredients.txt
[System.Collections.Generic.List[Int64]]$ids = @()
[System.Collections.Hashtable]$ranges = @{}
[System.Collections.ArrayList]$sortranges = @()
[System.Collections.ArrayList]$clonerange = @()

$idtotal = 0
$hit = $null

foreach ($line in $ingredients) {
    if ($line.Contains("-")){
        $rangekey, $rangevalue = $line.Split('-')
        write-host "Start: "$rangekey
        write-host "End: "$rangevalue
        if ($ranges.ContainsKey($rangekey)){
            Write-host "Duplicate Key detected: " $rangekey
            write-host "Current Value: "$ranges[$rangekey]
            if ([int64]$ranges[$rangekey] -lt [int64]$rangevalue) {
                write-host "Existing value"$ranges[$rangekey] "is less than new value" $rangevalue
                $ranges[$rangekey] = $rangevalue
                Write-host "Updated pair..."
                write-host "Start: "$rangekey
                write-host "New End: "$ranges[$rangekey]
                write-host ""
            } else {
                write-host "Existing value"$ranges[$rangekey] "is greater than or equal to new value" $rangevalue
                write-host ""
            }
        } else {
            $ranges.Add($rangekey, $rangevalue)
            write-host ""
        }
    }
}

$sorthash = $ranges.GetEnumerator() | Sort-Object -Property {[int64]$_.Key}
foreach ($hash in $sorthash.GetEnumerator()) {
    [void]$sortranges.Add($hash)
}

write-host "Sorted Ranges: " $sortranges
write-host "Range Count: " $sortranges.count

$iterator = 0

while ($hit -ne 0) {
    $hit = 0
    $iterator += 1
    write-host "Iteration: "$iterator
    $srcount = $sortranges.count-1
    for($i=0; $i -le $srcount; $i++){
        foreach ($item in $sortranges[$i]){
            $clonestring = [ordered]@{}
            write-host "Target Item: " $item
            $index = $sortranges.IndexOf($item)
            $key1 = $sortranges[$index][0].Key -as [Int64]
            $value1 = $sortranges[$index][0].Value -as [Int64]

            write-host "Index: "$index
            write-host "Key 1:" $key1
            write-host "Value 1:" $value1

            if ($index -lt $srcount){
                $key2 = $sortranges[$index+1][0].Key -as [Int64]
                $value2 = $sortranges[$index+1][0].Value -as [Int64]
                write-host "Key 2:" $key2
                write-host "Value 2:" $value2
                if ($value1 -lt $key2) {
                    $clonestring[$key1]=$value1
                } elseif ($value1 -ge $key2 -AND $value1 -le $value2) {
                    $clonestring[$key1]=$value2
                    $i += 1
                    $hit += 1
                    write-host "Updating pair: [$key1, $value2]"
                } elseif ($value1 -ge $key2 -AND $value1 -gt $value2){
                    $clonestring[$key1]=$value1
                    $i += 1
                    $hit += 1
                    write-host "Range 2 covered by Range 1. Removing Range 2"
                }
            } elseif ($index -eq $srcount) {
                if ($key1 -gt [int64]$sortranges[$index-1][0].Value) {
                    $clonestring[$key1]=$value1
                }
            }
            write-host ""
            foreach ($hash in $clonestring.GetEnumerator()) {
                [void]$clonerange.Add($hash)
            }
        }
    }
    $sortranges.Clear()
    $sortranges = $clonerange | ForEach-Object { , $_}
    $clonerange.Clear()
    write-host ""
}

write-host "Consolidated Sorted Ranges: " $sortranges
write-host "Range Count: " $sortranges.Count

foreach ($pair in $sortranges){
    write-host "Range Bot: "$pair[0].Key
    write-host "Range Top: "$pair[0].Value
    Write-Host ""
    if ([int64]$pair[0].Key -eq [int64]$pair[0].Value){
        $ids += 1 -as [int64]
    } elseif ([int64]$pair[0].Key -lt [int64]$pair[0].Value){
        $ids += $($pair[0].Value - $pair[0].Key + 1) -as [int64]
    } elseif ([int64]$pair[0].Key -gt [int64]$pair[0].Value){
        write-host "Invalid range: $pair"
    }
}

 [int64]$idtotal = @($ids | Measure-Object -sum).Sum
 write-host "Total Valid IDs: " $idtotal