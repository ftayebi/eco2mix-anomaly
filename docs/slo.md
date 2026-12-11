# Service level objectives (SLO)

An **SLI** is what we measure, an **SLO** is the target for it. Alert thresholds come
from these targets: an alert fires when a target is clearly at risk, not on every blip.
Baselines measured on 2026-12-11.

| SLI | Measured | SLO (target) | Alert (fires when) |
|---|---|---|---|
| API availability (`up{job="api"}`) | up | 99% of the time per 30 days | `ApiDown`: no API answers for 1 min (critical) |
| API server errors (5xx share of requests) | 0% | < 1% per 30 days | `ApiHighErrorRate`: > 5% over 5 min (critical) |
| API latency p95, read endpoints | ~5 ms (in the network) | < 250 ms | `ApiHighLatency`: p95 > 250 ms for 10 min (warning) |
| Data freshness (newest half-hour) | daily | new data at least every 36 h | `NoNewData` (warning) |
| Data quality (batches passing `validate`) | all passed | >= 95% of daily batches | `DataQualityFailed` (critical, per batch) |
| Model recall on reference events | 0.72 (test), 1.00 (rolling 365 d) | >= 0.70 | `ModelRecallLow` (warning) |
| False alarms per week (non-holiday) | 0.45 (test), 0.75 (rolling) | <= 1 per week | `FalseAlarmsHigh` (warning) |

Not covered by a latency SLO: `POST /train` (starts an Airflow run and returns at once)
and `POST /predict` (replay of a whole batch).

## How the alert thresholds follow from the SLOs

- **Error rate:** 1% per month is the budget. 5% for 5 minutes spends it about five
  times too fast: worth waking up for (critical). A slower burn is visible on the
  Grafana API panels.
- **Latency:** read endpoints answer in a few ms; 250 ms leaves room for Nginx, a
  slow MLflow and a real server, and is still fast for a dashboard user.
- **Model quality:** recall and false alarms are checked twice: by the promote rule
  before a new model goes live, and by the rolling Grafana alerts after.

Each alert has a runbook in [runbooks/](runbooks/README.md).
