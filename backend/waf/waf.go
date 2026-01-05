package waf

import (
    "log"
    "net/http"
    "strings"
)

func WAFMiddleware(next http.Handler) http.Handler {
    return http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
        log.Printf("WAF Middleware called for: %s", r.URL.String())
        clientIP := strings.Split(r.RemoteAddr, ":")[0]

        // Block IPs
        for _, blockedIP := range Config.BlockedIPs {
            if clientIP == blockedIP {
                log.Printf("Blocked IP: %s", clientIP)
                http.Error(w, "Forbidden", http.StatusForbidden)
                return
            }
        }

        // Rate limit
        if !CheckRateLimit(clientIP) {
            log.Printf("Rate limit exceeded: %s", clientIP)
            http.Error(w, "Too Many Requests", http.StatusTooManyRequests)
            return
        }

        // Inspect query + body + user-agent
        r.ParseForm()
        input := r.URL.RawQuery + r.Form.Encode() + InspectBody(r) + r.UserAgent()
        log.Printf("Debug: Input string: %s", input)
        log.Printf("Debug: Number of patterns: %d", len(CompiledPatterns))
        
        for i, pattern := range CompiledPatterns {
            if pattern.MatchString(input) {
                log.Printf("Pattern %d matched: %s", i, pattern.String())
                log.Printf("Blocked request from %s: %s", clientIP, r.URL.String())
                http.Error(w, "Forbidden", http.StatusForbidden)
                return
            }
        }

        next.ServeHTTP(w, r)
    })
}
