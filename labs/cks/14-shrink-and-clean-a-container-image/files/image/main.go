package main

import (
	"fmt"
	"net/http"
	"os"
)

func main() {
	http.HandleFunc("/", func(w http.ResponseWriter, _ *http.Request) { fmt.Fprintln(w, "status ok, uid", os.Getuid()) })
	if err := http.ListenAndServe(":8080", nil); err != nil {
		panic(err)
	}
}
