# ApiHighLatency (warning)

**Means:** the 95th percentile of API response time is above 250 ms for 10 minutes (SLO, see [slo](../slo.md)).

**Likely causes:** MLflow slow to answer (`/champion`); large responses (`/series` over a long range); CPU or memory pressure on the host; too few API replicas for the traffic.

**Check**
```bash
docker stats --no-stream
docker compose logs api --tail 50
```
Grafana: latency by endpoint: is it one endpoint or all?

**Fix**
- One endpoint: look at its query (time range, MLflow call) and cache if possible.
- All endpoints: free host resources or add a replica (`docker compose up -d --scale api=2`, Nginx balances them).
