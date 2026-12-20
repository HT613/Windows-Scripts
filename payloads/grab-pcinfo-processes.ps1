New-Item -Name "pcinfo.txt" -ItemType File -ErrorAction SilentlyContinue

Get-LocalUser | Out-File -FilePath "pcinfo.txt" -Append
Get-TimeZone | Out-File -FilePath "pcinfo.txt" -Append
Get-Volume | Out-File -FilePath "pcinfo.txt" -Append

Get-Process | Export-Csv -Path "processes.csv" -NoTypeInformation
Clear-History