package main

import (
	"fmt"
	"math/rand"
	"time"
)

func printNumber(num int, ch chan bool) {
	fmt.Println(num)
	ch <- true
}

func main() {
	rand.Seed(time.Now().UnixNano())
	filename := fmt.Sprintf("random_output_%d.txt", rand.Intn(10000))
	fmt.Printf("Printing numbers to simulate output file: %s\n", filename)

	ch := make(chan bool)

	for i := 1; i <= 10; i++ {
		go printNumber(i, ch)
	}

	for i := 1; i <= 10; i++ {
		<-ch
	}

	fmt.Println("All numbers printed.")
}