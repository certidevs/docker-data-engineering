package main

import (
	"fmt"
	"runtime"
)

func main() {
	fmt.Printf("Hola desde %s/%s\n", runtime.GOOS, runtime.GOARCH)
}
