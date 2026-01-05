# WAF Testing Guide for Windows PowerShell
# Make sure the WAF server is running first with: go run main.go

Write-Host "=== WAF Testing Guide ===" -ForegroundColor Green
Write-Host ""

# Test 1: Normal request (should succeed)
Write-Host "Test 1: Normal request" -ForegroundColor Yellow
Write-Host "curl http://localhost:8080/"
$response1 = Invoke-RestMethod -Uri "http://localhost:8080/" -Method GET
Write-Host "Response: $response1"
Write-Host ""

# Test 2: SQL Injection attempt (should be blocked)
Write-Host "Test 2: SQL Injection attempt" -ForegroundColor Yellow
Write-Host "curl 'http://localhost:8080/?id=1%20union%20select%20*%20from%20users'"
try {
    $response2 = Invoke-RestMethod -Uri "http://localhost:8080/?id=1%20union%20select%20*%20from%20users" -Method GET
    Write-Host "Response: $response2"
} catch {
    Write-Host "BLOCKED: $($_.Exception.Response.StatusCode) - WAF is working!" -ForegroundColor Red
}
Write-Host ""

# Test 3: XSS attempt (should be blocked)
Write-Host "Test 3: XSS attempt" -ForegroundColor Yellow
Write-Host "curl 'http://localhost:8080/?name=<script>alert(\`"xss\`")</script>'"
try {
    $response3 = Invoke-RestMethod -Uri "http://localhost:8080/?name=<script>alert(`"xss`")</script>" -Method GET
    Write-Host "Response: $response3"
} catch {
    Write-Host "BLOCKED: $($_.Exception.Response.StatusCode) - WAF is working!" -ForegroundColor Red
}
Write-Host ""

# Test 4: POST request with SQL injection (should be blocked)
Write-Host "Test 4: POST request with SQL injection" -ForegroundColor Yellow
Write-Host "curl -X POST http://localhost:8080/ -d 'username=admin&password=drop table users'"
try {
    $response4 = Invoke-RestMethod -Uri "http://localhost:8080/" -Method POST -Body "username=admin&password=drop table users"
    Write-Host "Response: $response4"
} catch {
    Write-Host "BLOCKED: $($_.Exception.Response.StatusCode) - WAF is working!" -ForegroundColor Red
}
Write-Host ""

# Test 5: Multiple rapid requests to test rate limiting
Write-Host "Test 5: Rate limiting test (making 10 rapid requests)" -ForegroundColor Yellow
for ($i = 1; $i -le 10; $i++) {
    Write-Host "Request $i:" -NoNewline
    try {
        $response = Invoke-RestMethod -Uri "http://localhost:8080/" -Method GET
        Write-Host " OK" -ForegroundColor Green
    } catch {
        Write-Host " RATE LIMITED" -ForegroundColor Red
    }
    Start-Sleep -Milliseconds 100
}
Write-Host ""

Write-Host "=== Manual Testing Commands ===" -ForegroundColor Cyan
Write-Host "1. Normal request:"
Write-Host "   curl http://localhost:8080/"
Write-Host ""
Write-Host "2. SQL injection test:"
Write-Host "   curl 'http://localhost:8080/?id=1%20union%20select%20*%20from%20users'"
Write-Host ""
Write-Host "3. XSS test:"
Write-Host "   curl 'http://localhost:8080/?name=<script>alert(\`"xss\`")</script>'"
Write-Host ""
Write-Host "4. POST with SQL injection:"
Write-Host "   curl -X POST http://localhost:8080/ -d 'password=drop table users'"
Write-Host ""
Write-Host "5. Check logs:"
Write-Host "   Get-Content waf.log -Wait -Tail 20"
Write-Host ""
Write-Host "=== Testing Complete ===" -ForegroundColor Green