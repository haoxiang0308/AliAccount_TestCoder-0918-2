package main

import (
	"fmt"
)

func printNumbers(start, end int) {
	for i := start; i <= end; i++ {
		fmt.Println(i)
	}
}

func main() {
	// 启动一个goroutine来打印数字1到10
	go printNumbers(1, 10)

	// 主goroutine等待一小段时间，确保其他goroutine有时间执行
	// 在实际应用中，应使用sync.WaitGroup等更健壮的同步机制
	// 这里使用一个简单的for循环来模拟等待
	done := make(chan bool)
	go func() {
		printNumbers(1, 10)
		done <- true
	}()

	<-done
}
