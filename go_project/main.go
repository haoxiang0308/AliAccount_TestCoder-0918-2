package main

import (
	"fmt"
	"math/rand"
	"time"
)

func main() {
	// Seed the random number generator
	rand.Seed(time.Now().UnixNano())

	// Create a channel to receive numbers from goroutines
	ch := make(chan int, 10)

	// Launch 10 goroutines
	for i := 1; i <= 10; i++ {
		go func(num int) {
			// Simulate some work with a random delay
			delay := time.Duration(rand.Intn(500)) * time.Millisecond
			time.Sleep(delay)
			// Send the number to the channel
			ch <- num
		}(i)
	}

	// Collect and print the results
	for i := 1; i <= 10; i++ {
		num := <-ch
		fmt.Println(num)
	}
}