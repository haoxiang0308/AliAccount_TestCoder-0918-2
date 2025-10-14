package main

import (
	"fmt"
	"time"
)

func printNumbers(start, end int) {
	for i := start; i <= end; i++ {
		fmt.Println(i)
		time.Sleep(100 * time.Millisecond) // Small delay to see the effect of concurrency
	}
}

func main() {
	// Start a goroutine to print numbers 1 to 10
	go printNumbers(1, 10)

	// Sleep for a bit to allow the goroutine to finish before the main program exits
	time.Sleep(2 * time.Second)
}