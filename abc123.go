package main

import (
	"fmt"
	"time"
)

func printNumbers() {
	for i := 1; i <= 10; i++ {
		fmt.Println(i)
	}
}

func main() {
	go printNumbers()
	// 等待一段时间，确保协程有时间执行
	time.Sleep(1 * time.Second)
}