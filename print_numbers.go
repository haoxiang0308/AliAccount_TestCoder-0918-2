package main

import (
	"fmt"
)

func printNumbers(start, end int) {
	for i := start; i <= end; i++ {
		go func(num int) {
			fmt.Println(num)
		}(i)
	}
}

func main() {
	printNumbers(1, 10)
	// To prevent the main goroutine from exiting before the others finish,
	// we would normally use sync.WaitGroup. For this simple example, we'll use a channel.
	done := make(chan bool)
	go func() {
		printNumbers(1, 10)
		done <- true
	}()
	<-done
}