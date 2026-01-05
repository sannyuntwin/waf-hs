package main

import (
	"fmt"
	"os"
)

func main() {
	// Check current directory
	dir, err := os.Getwd()
	if err != nil {
		fmt.Printf("Error getting current dir: %v\n", err)
	} else {
		fmt.Printf("Current directory: %s\n", dir)
	}

	// Check if config/rules.yaml exists
	if _, err := os.Stat("config/rules.yaml"); os.IsNotExist(err) {
		fmt.Printf("config/rules.yaml does not exist\n")
	} else {
		fmt.Printf("config/rules.yaml exists\n")
	}

	// Check if we can create waf.log
	f, err := os.Create("waf.log")
	if err != nil {
		fmt.Printf("Cannot create waf.log: %v\n", err)
	} else {
		fmt.Printf("waf.log created successfully\n")
		f.Close()
		os.Remove("waf.log") // Clean up
	}
}