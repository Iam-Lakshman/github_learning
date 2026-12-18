# Server Health Check - Version 2

$Servers = @(
    "localhost"
)

foreach ($Server in $Servers) {

    Write-Host "Checking server: $Server"

    if (Test-Connection -ComputerName $Server -Count 1 -Quiet) {
        Write-Host "$Server is reachable" -ForegroundColor Green
    }
    else {
        Write-Host "$Server is not reachable" -ForegroundColor Red
    }
}
