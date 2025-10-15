package main

import (
	"fmt"
	"net/http"
)

func main() {
	http.HandleFunc("/", func(w http.ResponseWriter, r *http.Request) {
		fmt.Fprintf(w, "Hello, Docker multi-stage build!")
	})

	port := ":8080"
	fmt.Printf("Server starting on port %s\n", port)
	http.ListenAndServe(port, nil)
}