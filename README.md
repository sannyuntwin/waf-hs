<!-- to run this project 
cd backend && go run main.go

cd frontend
- npm install
- npm run dev  -->


<!-- ======================================================= -->
<!-- 📋 Your Testing Commands (Git Bash/MINGW64): -->

<!-- # 1. Run the comprehensive test script:
chmod +x backend/test_waf_bash.sh
./backend/test_waf_bash.sh

# 2. Manual testing:
curl http://localhost:8080/                          # Normal (should work)
curl 'http://localhost:8080/?name=<script>'         # XSS (should be blocked)
curl 'http://localhost:8080/?data=onerror='         # XSS (should be blocked) 
curl 'http://localhost:8080/?id=union+select'      # SQL injection test
curl 'http://localhost:8080/?id=drop+table'        # SQL injection test

# 3. Watch live logs:
cd backend && tail -f waf.log -->

<!-- $ curl "http://localhost:8080/?name=<script>"
Forbidden -->

