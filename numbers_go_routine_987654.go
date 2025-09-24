package main

import (
	"fmt"
)

func printNumbers(start, end int, done chan bool) {
	for i := start; i <= end; i++ {
		fmt.Println(i)
	}
	done <- true // Send signal when goroutine is done
}

func main() {
	done := make(chan bool) // Create a channel to synchronize

	go printNumbers(1, 5, done)   // Launch first goroutine
	go printNumbers(6, 10, done)  // Launch second goroutine

	<-done // Wait for first goroutine to finish
	<-done // Wait for second goroutine to finish
}