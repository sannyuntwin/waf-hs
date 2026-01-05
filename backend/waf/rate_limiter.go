package waf

import (
    "time"
)

var ipRequests = make(map[string][]time.Time)

func CheckRateLimit(ip string) bool {
    now := time.Now()
    ipRequests[ip] = append(ipRequests[ip], now)

    // Keep only last 1 minute requests
    filtered := []time.Time{}
    for _, t := range ipRequests[ip] {
        if now.Sub(t) < time.Minute {
            filtered = append(filtered, t)
        }
    }
    ipRequests[ip] = filtered

    return len(filtered) <= Config.RateLimitPerMinute
}
