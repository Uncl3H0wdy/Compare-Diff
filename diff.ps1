$sourceRoot = Read-Host = "Enter Source Folder"
$targetRoot = Read-Host = "Enter Target Folder"

$source = Get-ChildItem -Recurse -File -Path $sourceRoot |
    Select-Object @{Name="RelativePath";Expression={$_.FullName.Substring($sourceRoot.Length)}}

$target = Get-ChildItem -Recurse -File -Path $backupRoot |
    Select-Object @{Name="RelativePath";Expression={$_.FullName.Substring($targetRoot.Length)}}

Compare-Object $source $target -Property RelativePath |
ForEach-Object {
    if ($_.SideIndicator -eq "<=") {
        Write-Host "Missing in Backup: $($_.RelativePath)" -ForegroundColor Red
    }
    elseif ($_.SideIndicator -eq "=>") {
        Write-Host "Missing in Source: $($_.RelativePath)" -ForegroundColor Yellow
    }
}