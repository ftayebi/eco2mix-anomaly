# Runbooks

One page per alert: what it means, likely causes, how to check, how to fix.
Every alert links here through its `runbook_url` annotation.
All alerts are e-mailed by Alertmanager by severity (see `monitoring/alertmanager/`).

| Alert | Source | Severity | Runbook |
|---|---|---|---|
| ApiDown | Prometheus | critical | [api-down](api-down.md) |
| ApiHighErrorRate | Prometheus | critical | [api-high-error-rate](api-high-error-rate.md) |
| ApiAuthFailuresSpike | Prometheus | warning | [api-auth-failures](api-auth-failures.md) |
| ApiHighLatency | Prometheus | warning | [api-high-latency](api-high-latency.md) |
| NoNewData | Prometheus | warning | [no-new-data](no-new-data.md) |
| DriftDetected | Prometheus | warning | [drift](drift.md) |
| DataQualityFailed | Grafana | critical | [data-quality-failed](data-quality-failed.md) |
| InputDrift | Grafana | warning | [drift](drift.md) |
| PredictionDrift | Grafana | warning | [drift](drift.md) |
| ModelRecallLow | Grafana | warning | [model-recall-low](model-recall-low.md) |
| FalseAlarmsHigh | Grafana | warning | [false-alarms-high](false-alarms-high.md) |
| AlertLoadHigh | Grafana | warning | [alert-load-high](alert-load-high.md) |
| NewChampion | Grafana | info | [new-champion](new-champion.md) |
