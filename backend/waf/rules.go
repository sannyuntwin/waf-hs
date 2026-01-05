package waf

import (
    "gopkg.in/yaml.v3"
    "os"
    "log"
    "regexp"
)

// WAFConfig holds all rules and settings
type WAFConfig struct {
    BlockedPatterns    map[string][]string `yaml:"blocked_patterns"`
    RateLimitPerMinute int                 `yaml:"rate_limit_per_minute"`
    BlockedIPs         []string            `yaml:"blocked_ips"`
}

// Config is the global config
var Config WAFConfig

// CompiledPatterns stores regex compiled from blocked patterns
var CompiledPatterns []*regexp.Regexp

// LoadRules loads rules from a YAML file
func LoadRules(path string) {
    data, err := os.ReadFile(path)
    if err != nil {
        log.Fatal("Failed to read rules file:", err)
    }

    err = yaml.Unmarshal(data, &Config)
    if err != nil {
        log.Fatal("Failed to parse rules file:", err)
    }

    CompiledPatterns = []*regexp.Regexp{}
    for _, patterns := range Config.BlockedPatterns {
        for _, p := range patterns {
            CompiledPatterns = append(CompiledPatterns, regexp.MustCompile("(?i)"+p))
        }
    }

    log.Println("WAF rules loaded successfully")
}
