$ErrorActionPreference = 'Stop'
$taskProject = (Resolve-Path -LiteralPath 'D:/XilinxProjects/project_3').Path.TrimEnd('\')
$taskBackup = 'D:\XilinxProjects\project_3_cleanup_backup_20261129\generated_cache'
$taskBackupFull = [IO.Path]::GetFullPath($taskBackup).TrimEnd('\')
if ($taskProject -ne 'D:\XilinxProjects\project_3') { throw 'Unexpected project root' }
if ($taskBackupFull -ne 'D:\XilinxProjects\project_3_cleanup_backup_20261129\generated_cache') { throw 'Unexpected backup root' }
$taskPlan = Get-Content -Raw -LiteralPath "$taskProject\reports\cleanup_git_20261129\approved_cache_cleanup.json" | ConvertFrom-Json
$taskMoved = @()
$taskMovedBytes = [long]0
$taskErrors = @()
foreach ($taskEntry in @($taskPlan.safe_directory_targets) + @($taskPlan.safe_file_targets)) {
    $taskSource = [IO.Path]::GetFullPath($taskEntry.path)
    if (-not $taskSource.StartsWith($taskProject + '\', [StringComparison]::OrdinalIgnoreCase)) { throw 'Source outside project' }
    $taskRelative = $taskSource.Substring($taskProject.Length + 1)
    $taskDestination = [IO.Path]::GetFullPath((Join-Path $taskBackupFull $taskRelative))
    if (-not $taskDestination.StartsWith($taskBackupFull + '\', [StringComparison]::OrdinalIgnoreCase)) { throw 'Destination outside backup' }
    if (-not (Test-Path -LiteralPath $taskSource)) {
        if (Test-Path -LiteralPath $taskDestination) {
            $taskMoved += @{ source=$taskSource; destination=$taskDestination; bytes=$taskEntry.bytes; recovered_receipt=$true }
            $taskMovedBytes += [long]$taskEntry.bytes
        }
        continue
    }
    try {
        if (Test-Path -LiteralPath $taskDestination) { throw 'Backup target already exists; no overwrite' }
        $taskItem = Get-Item -LiteralPath $taskSource -Force
        if (($taskItem.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) { throw 'Reparse point rejected' }
        New-Item -ItemType Directory -Path ([IO.Path]::GetDirectoryName($taskDestination)) -Force | Out-Null
        Move-Item -LiteralPath $taskSource -Destination $taskDestination -ErrorAction Stop
        $taskMoved += @{ source=$taskSource; destination=$taskDestination; bytes=$taskEntry.bytes }
        $taskMovedBytes += [long]$taskEntry.bytes
    } catch {
        $taskErrors += @{ source=$taskSource; error=$_.Exception.Message }
    }
}
$taskReceipt = @{
    status='REVERSIBLE_CACHE_QUARANTINE'
    project=$taskProject
    backup=$taskBackupFull
    moved=$taskMoved
    errors=$taskErrors
    logical_bytes_outside_project=$taskMovedBytes
    disk_space_freed=0
    note='Deletion rejected by automatic policy; caches moved reversibly outside project. No source or sealed evidence deleted.'
}
$taskReceipt | ConvertTo-Json -Depth 8 | Set-Content -Encoding UTF8 -LiteralPath "$taskProject\reports\cleanup_git_20261129\quarantine_receipt.json"
Write-Output ('MOVED_TARGETS=' + $taskMoved.Count)
Write-Output ('ERRORS=' + $taskErrors.Count)
Write-Output ('GiB_OUTSIDE_PROJECT=' + [Math]::Round($taskReceipt.logical_bytes_outside_project / 1GB,3))
