package main

import (
	"fmt"
	"net/http"
)

func handler(w http.ResponseWriter, r *http.Request) {
	fmt.Fprintf(w, "Hello")
}

func main() {
	http.HandleFunc("/", handler)
	fmt.Println("Server starting on :9000...")
	err := http.ListenAndServe(":9000", nil)
	if err != nil {
		fmt.Printf("Error starting server: %v\n", err)
	}
}