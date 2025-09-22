package main

import (
	"fmt"
	"math/rand"
	"time"
)

func printNumber(id int, ch chan bool) {
	// 为了演示goroutine的并发性，我们让每个goroutine随机等待一段时间
	rand.Seed(time.Now().UnixNano())
	time.Sleep(time.Duration(rand.Intn(1000)) * time.Millisecond)
	fmt.Printf("Goroutine %d prints: %d\n", id, id)
	// 通知主goroutine此任务已完成
	ch <- true
}

func main() {
	// 创建一个带缓冲的channel，容量为10，用于接收10个goroutine的完成信号
	done := make(chan bool, 10)

	// 启动10个goroutine
	for i := 1; i <= 10; i++ {
		go printNumber(i, done)
	}

	// 等待所有goroutine完成
	// 主goroutine会在这里阻塞，直到从channel中接收到10个值
	for i := 1; i <= 10; i++ {
		<-done
	}

	fmt.Println("All goroutines finished.")
}