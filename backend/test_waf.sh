#!/bin/bash

echo "=== WAF Testing Guide ==="
echo ""

# Test 1: Normal request (should succeed)
echo "Test 1: Normal request"
echo "curl http://localhost:8080/"
curl -s http://localhost:8080/
echo ""
echo ""

# Test 2: SQL Injection attempt (should be blocked)
echo "Test 2: SQL Injection attempt"
echo "curl 'http://localhost:8080/?id=1%20union%20select%20*%20from%20users'"
curl -s 'http://localhost:8080/?id=1%20union%20select%20*%20from%20users'
echo ""
echo ""

# Test 3: XSS attempt (should be blocked)
echo "Test 3: XSS attempt"
echo "curl 'http://localhost:8080/?name=<script>alert(\"xss\")</script>'"
curl -s 'http://localhost:8080/?name=<script>alert("xss")</script>'
echo ""
echo ""

# Test 4: POST request with SQL injection (should be blocked)
echo "Test 4: POST request with SQL injection"
echo "curl -X POST http://localhost:8080/ -d 'username=admin&password=drop table users'"
curl -s -X POST http://localhost:8080/ -d 'username=admin&password=drop table users'
echo ""
echo ""

# Test 5: User-Agent XSS (should be blocked)
echo "Test 5: XSS in User-Agent"
echo "curl -H 'User-Agent: <script>alert(\"xss\")</script>' http://localhost:8080/"
curl -s -H 'User-Agent: <script>alert("xss")</script>' http://localhost:8080/
echo ""
echo ""

# Test 6: Multiple rapid requests to test rate limiting
echo "Test 6: Rate limiting test (making 5 rapid requests)"
for i in {1..5}; do
  echo "Request $i:"
  curl -s http://localhost:8080/
  echo ""
  sleep 0.1
done
echo ""

echo "=== Testing Complete ==="
echo "Check the waf.log file to see detailed WAF activity logs"