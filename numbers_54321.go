package main

import (
	"fmt"
	"time"
)

func printNumbers(start, end int) {
	for i := start; i <= end; i++ {
		fmt.Println(i)
		time.Sleep(100 * time.Millisecond) // 添加短暂延迟以便观察并发效果
	}
}

func main() {
	// 启动一个协程来打印1到5
	go printNumbers(1, 5)

	// 在主协程中打印6到10
	printNumbers(6, 10)

	// 给子协程一些时间来完成
	time.Sleep(600 * time.Millisecond)
}