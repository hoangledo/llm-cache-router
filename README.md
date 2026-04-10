# llm-cache-router

A production-grade Go reverse proxy that reduces LLM inference costs and latency
via semantic caching and approximate nearest neighbor request routing.

## Architecture

```
Client Request
      │
      ▼
  Proxy Layer          ← intercepts OpenAI-compatible API calls
      │
      ▼
 Embed Pipeline        ← local ONNX model, no external embedding API
      │
      ▼
  LSH Index            ← locality-sensitive hashing ANN (implemented from scratch)
      │
   ┌──┴──┐
   │     │
HIT │     │ MISS
   │     │
   ▼     ▼
 Cache  Upstream LLM
   │     │
   └──┬──┘
      │
      ▼
   Response
  + Metrics            ← Prometheus histograms, p50/p95/p99
```

## Components

| Package | Responsibility |
|---|---|
| `internal/proxy` | HTTP reverse proxy, request interception, SSE handling |
| `internal/embed` | ONNX runtime embedding pipeline |
| `internal/lsh` | Locality-sensitive hashing, ANN search |
| `internal/cache` | LFU + TTL eviction, thread-safe storage |
| `internal/metrics` | Prometheus instrumentation |
| `internal/config` | Environment-based configuration |

## Quickstart

```bash
cp .env.example .env
# Set UPSTREAM_URL, OPENAI_API_KEY
make run
```

## Benchmarks

```bash
make bench
# Results saved to bench/results/YYYY-MM-DD.txt
```

See [bench/README.md](bench/README.md) for methodology and test conditions.
