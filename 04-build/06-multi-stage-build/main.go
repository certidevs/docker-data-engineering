package main

import (
	"fmt"
	"net/http"
	"runtime"
)

func mensaje() string {
	return fmt.Sprintf("Hola desde %s/%s", runtime.GOOS, runtime.GOARCH)
}

func main() {
	http.HandleFunc("/", func(w http.ResponseWriter, _ *http.Request) {
		fmt.Fprintln(w, mensaje())
	})
	http.ListenAndServe(":8080", nil)
}
