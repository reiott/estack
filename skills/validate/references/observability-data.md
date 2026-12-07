# Observability, data correctness and experiments
- Define incident or test window, timezone, scope, workload, versions, baseline and data freshness. Align metrics/logs/traces by timestamp, request/job IDs and deployment events. Avoid comparing different aggregations or mismatched workloads.
- Use RED (rate/errors/duration) for services and USE (utilization/saturation/errors) for resources. For batches include completion latency, throughput, freshness, retries, backlog, late/missing data and correctness. Account for percentile aggregation and missing telemetry.
- Evidence hierarchy: actual bounded observation; repository/config; documented intent; version-matched upstream docs; inference; unknown. Evidence can contradict docs; report conflict rather than select convenient facts.
- Data validation: schema, partitions, row counts, duplicates, nulls, aggregates, deterministic samples and checksums where compatible; reconcile late writes and idempotence. Counts alone are insufficient. Avoid extracting sensitive rows or costly full scans; agree on scoped checks.
- Controlled experiment: baseline, one variable, comparable inputs, repeated samples, success and guardrail metrics, stop threshold and rollback; report uncertainty. Distinguish no evidence from evidence of absence.
References: https://prometheus.io/docs/ ; https://opentelemetry.io/docs/ ; https://sre.google/books/ .
