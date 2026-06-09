$registryPath = "HKLM:\SOFTWARE\Microsoft\Enrollments"

$keysToDelete = Get-ChildItem -Path $registryPath | Where-Object {

$_.PSChildName -notin @("Context", "Ownership", "Status", "ValidNodePaths")

}

foreach ($key in $keysToDelete) {

Write-Host "Deleting key: $($key.PSChildName)"

Remove-Item -Path "$registryPath\$($key.PSChildName)" -Recurse -Force

}