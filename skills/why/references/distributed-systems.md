# Distributed systems and SRE
Use for cross-node services and reliability; this is a checklist, not a claim about the target.
- Map control/data/metadata paths, membership, state ownership, consistency, replication, quorum, leader election, fencing, failure domains and backpressure. Separate safety from liveness.
- Trace timeouts, retries, jitter, retry budgets, idempotency, duplicate delivery and partial failure; check whether retries amplify overload. Distinguish client-visible success from durable commit.
- Measure availability, error rate, throughput and p50/p95/p99 latency against an explicit SLI/SLO. Correlate saturation, queueing and errors across the same window; use per-node distributions rather than averages alone.
- For changes, check mixed-version protocol compatibility, quorum during rolling change, recovery time, capacity headroom and stateful rollback. Never deliberately partition or kill production nodes to test a hypothesis without explicit approval.
- Verification: bounded synthetic request, invariant checks, replica convergence, recovery time and error budget impact. Use approved isolated fault tests only.
Sources to consult if allowed: https://sre.google/books/ ; https://aws.amazon.com/builders-library/ .
