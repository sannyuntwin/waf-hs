#!/bin/bash

echo "=== WAF Testing Guide for Git Bash ==="
echo ""

echo "=== Test 1: Normal Request ==="
echo "Command: curl http://localhost:8080/"
curl -s http://localhost:8080/
echo ""
echo ""

echo "=== Test 2: XSS Attack (<script>) ==="
echo "Command: curl 'http://localhost:8080/?name=<script>'"
curl -s 'http://localhost:8080/?name=<script>' && echo " - NOT BLOCKED!" || echo " - BLOCKED (Expected!)"
echo ""
echo ""

echo "=== Test 3: XSS Attack (onerror) ==="
echo "Command: curl 'http://localhost:8080/?data=onerror='"
curl -s 'http://localhost:8080/?data=onerror=' && echo " - NOT BLOCKED!" || echo " - BLOCKED (Expected!)"
echo ""
echo ""

echo "=== Test 4: SQL Injection (union select) ==="
echo "Command: curl 'http://localhost:8080/?id=union+select'"
curl -s 'http://localhost:8080/?id=union+select' && echo " - NOT BLOCKED!" || echo " - BLOCKED (Expected!)"
echo ""
echo ""

echo "=== Test 5: SQL Injection (drop table) ==="
echo "Command: curl 'http://localhost:8080/?id=drop+table'"
curl -s 'http://localhost:8080/?id=drop+table' && echo " - NOT BLOCKED!" || echo " - BLOCKED (Expected!)"
echo ""
echo ""

echo "=== Test 6: POST Request with XSS ==="
echo "Command: curl -X POST http://localhost:8080/ -d 'name=<script>'"
curl -s -X POST http://localhost:8080/ -d 'name=<script>' && echo " - NOT BLOCKED!" || echo " - BLOCKED (Expected!)"
echo ""
echo ""

echo "=== Test 7: Rate Limiting Test ==="
echo "Making 10 rapid requests to test rate limiting..."
for i in {1..10}; do
    echo -n "Request $i: "
    curl -s http://localhost:8080/ >/dev/null && echo "OK" || echo "RATE LIMITED"
done
echo ""
echo ""

echo "=== Test 8: User-Agent XSS ==="
echo "Command: curl -H 'User-Agent: <script>alert(\"xss\")</script>' http://localhost:8080/"
curl -s -H 'User-Agent: <script>alert("xss")</script>' http://localhost:8080/ && echo " - NOT BLOCKED!" || echo " - BLOCKED (Expected!)"
echo ""
echo ""

echo "=== Testing Complete! ==="
echo "Check logs with: cd backend && cat waf.log"
echo ""
echo "=== Individual Commands for Manual Testing ==="
echo "# Normal request:"
echo "curl http://localhost:8080/"
echo ""
echo "# XSS tests (should be blocked):"
echo "curl 'http://localhost:8080/?name=<script>'"
echo "curl 'http://localhost:8080/?data=onerror='"
echo ""
echo "# SQL injection tests:"
echo "curl 'http://localhost:8080/?id=union+select'"
echo "curl 'http://localhost:8080/?id=drop+table'"
echo ""
echo "# Watch logs:"
echo "cd backend && tail -f waf.log"