# Rate limiting test script
Write-Host "Testing rate limiting..." -ForegroundColor Green
Write-Host "Making 65 rapid requests to test rate limiting (60 requests per minute limit)" -ForegroundColor Yellow

for ($i = 1; $i -le 65; $i++) {
    try {
        $response = Invoke-RestMethod -Uri "http://localhost:8080/" -Method GET -TimeoutSec 1
        if ($response) {
            Write-Host "Request $i: OK" -ForegroundColor Green
        }
    } catch {
        Write-Host "Request $i: RATE LIMITED ($($_.Exception.Response.StatusCode))" -ForegroundColor Red
    }
    
    # Small delay to avoid overwhelming the system
    if ($i % 10 -eq 0) {
        Start-Sleep -Milliseconds 100
    }
}

Write-Host "`nRate limiting test completed!" -ForegroundColor Green