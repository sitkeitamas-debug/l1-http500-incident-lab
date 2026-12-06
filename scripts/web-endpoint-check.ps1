param(
    [Parameter(Mandatory = $true)]
    [string]$Url
)

Write-Host "=== L1 WEB ENDPOINT ELLENŐRZÉS ===" -ForegroundColor Cyan
Write-Host "Időpont: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')"
Write-Host "Cél URL: $Url`n"

$sw = [System.Diagnostics.Stopwatch]::StartNew()
try {
    $response = Invoke-WebRequest -Uri $Url -Method Get -UseBasicParsing -TimeoutSec 10 -ErrorAction Stop
    $sw.Stop()
    Write-Host "Státuszkód: $([int]$response.StatusCode) ($($response.StatusDescription))" -ForegroundColor Green
    Write-Host "Válaszidő:  $($sw.ElapsedMilliseconds) ms"
} catch {
    $sw.Stop()
    $statusCode = $_.Exception.Response.StatusCode.value__
    if ($statusCode) {
        Write-Host "HTTP Hiba státuszkód: $statusCode" -ForegroundColor Red
    } else {
        Write-Host "Kapcsolódási hiba: $($_.Exception.Message)" -ForegroundColor Red
    }
    Write-Host "Eltelt idő: $($sw.ElapsedMilliseconds) ms"
}
