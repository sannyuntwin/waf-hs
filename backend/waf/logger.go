package waf

import (
    "log"
    "os"
)

// InitLogger initializes logging to waf.log
func InitLogger() {
    f, err := os.OpenFile("waf.log", os.O_APPEND|os.O_CREATE|os.O_WRONLY, 0644)
    if err != nil {
        log.Fatal(err)
    }
    log.SetOutput(f)
    log.SetFlags(log.LstdFlags | log.Lshortfile)
}
