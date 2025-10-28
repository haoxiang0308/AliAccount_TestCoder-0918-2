package main

import (
	"fmt"
	"time"
)

func printNumbers() {
	for i := 1; i <= 10; i++ {
		fmt.Println(i)
		time.Sleep(100 * time.Millisecond) // 添加短暂延迟以观察协程效果
	}
}

func main() {
	// 启动一个协程来执行printNumbers函数
	go printNumbers()

	// 等待协程完成
	time.Sleep(2 * time.Second)
}