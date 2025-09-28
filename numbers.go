package main

import (
	"fmt"
)

func printNumber(start, end int) {
	for i := start; i <= end; i++ {
		fmt.Println(i)
	}
}

func main() {
	// 启动一个goroutine来打印数字1到10
	go printNumber(1, 10)

	// 主协程需要等待一段时间，以确保其他协程有时间执行
	// 在实际应用中，应使用 sync.WaitGroup 或 channel 来同步
	// 这里使用一个简单的打印来演示，实际输出可能不完整或不可靠
	fmt.Scanln() // 等待用户输入，以保持程序运行
}
