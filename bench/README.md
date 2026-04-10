# Benchmark Methodology

All benchmarks run on: [fill in your machine specs]

## Reproducibility

```bash
make bench
```

Results are committed to `bench/results/YYYY-MM-DD.txt` alongside
any performance-relevant code change.

## Test Conditions

- Dataset: synthetic prompt corpus, power-law distribution of unique queries
- Cache size: 10,000 embeddings
- LSH bands: 20, rows per band: 5 (tunable via config)
- Embedding model: all-MiniLM-L6-v2 via ONNX runtime

## Key Metrics

| Metric | Target | Actual |
|---|---|---|
| Cache lookup p99 | < 1ms | TBD |
| Embedding pipeline p99 | < 5ms | TBD |
| Cache hit rate (10k corpus) | > 70% | TBD |
| Cost reduction vs baseline | > 60% | TBD |
