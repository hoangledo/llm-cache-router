package main

import (
	"log/slog"
	"os"
)

func main() {
	logger := slog.New(slog.NewJSONHandler(os.Stdout, nil))
	logger.Info("llm-cache-router starting")
	// TODO: wire config → proxy → cache → lsh → metrics
}
