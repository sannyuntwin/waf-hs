package main

import (
    "fmt"
    "log"
    "net/http"

    "waf-go/waf" // use your local folder name, if module name is waf-go, use "github.com/username/waf-go/waf"
)

func main() {
    fmt.Println("Starting WAF server initialization...")
    
    // Initialize logging
    fmt.Println("Initializing logger...")
    waf.InitLogger()
    fmt.Println("Logger initialized successfully")

    // Load rules from YAML
    fmt.Println("Loading rules from config/rules.yaml...")
    waf.LoadRules("config/rules.yaml")
    fmt.Println("Rules loaded successfully")

    // Create HTTP server
    mux := http.NewServeMux()
    mux.HandleFunc("/", func(w http.ResponseWriter, r *http.Request) {
        fmt.Fprintf(w, "Welcome to a professional WAF-protected site!")
    })

    fmt.Println("Starting WAF server on :8080")
    if err := http.ListenAndServe(":8080", waf.WAFMiddleware(mux)); err != nil {
        log.Printf("Server error: %v", err)
    }
}
