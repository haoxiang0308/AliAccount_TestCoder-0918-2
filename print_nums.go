package main

import (
	"fmt"
	"time"
)

func printNumbers(start, end int) {
	for i := start; i <= end; i++ {
		fmt.Println(i)
		time.Sleep(100 * time.Millisecond) // Add a small delay to see the concurrency
	}
}

func main() {
	// Start a goroutine to print numbers 1 to 5
	go printNumbers(1, 5)

	// Print numbers 6 to 10 from the main goroutine
	printNumbers(6, 10)

	// Give the other goroutine time to finish
	time.Sleep(600 * time.Millisecond)
}