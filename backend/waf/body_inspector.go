package waf

import (
    "io"
    "net/http"
    "strings"
    "log"
)

func InspectBody(r *http.Request) string {
    if r.Method == http.MethodPost || r.Method == http.MethodPut {
        body, err := io.ReadAll(r.Body)
        if err != nil {
            log.Println("Failed to read body:", err)
            return ""
        }
        r.Body = io.NopCloser(strings.NewReader(string(body))) // reset for next middleware
        return string(body)
    }
    return ""
}
