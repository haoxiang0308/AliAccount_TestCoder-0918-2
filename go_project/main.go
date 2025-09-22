package main

import (
	"fmt"
	"math/rand"
	"time"
)

func main() {
	// 使用当前时间戳作为随机种子，确保每次运行结果不同
	rand.Seed(time.Now().UnixNano())
	
	// 创建一个带缓冲的通道，缓冲大小为10
	ch := make(chan int, 10)

	// 启动10个协程
	for i := 1; i <= 10; i++ {
		go func(num int) {
			// 每个协程随机等待一段时间 (0-1000毫秒)
			delay := time.Duration(rand.Intn(1000)) * time.Millisecond
			time.Sleep(delay)
			
			// 将数字发送到通道
			ch <- num
		}(i)
	}

	// 从通道接收10个数字并打印
	// 使用map来存储已接收的数字，避免重复打印（虽然在此例中不会重复）
	received := make(map[int]bool)
	for i := 0; i < 10; i++ {
		num := <-ch
		if !received[num] {
			fmt.Println(num)
			received[num] = true
		}
	}
}