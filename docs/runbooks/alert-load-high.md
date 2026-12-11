# AlertLoadHigh (warning)

**Means:** many anomaly days in the last 7 days: the alert load for the people reading the anomalies is too high.

**Likely causes:** a real unusual week (weather, events); drift; a model problem.

**Check**
- Grafana: `anomaly_days_last_7d` and drift panels.
- Compare with the baselines (RTE forecast gap, same hour last week): do they also see anomalies?

**Fix**
- Real event: no action, note it.
- Baselines see nothing unusual: treat as false alarms, see [false-alarms-high](false-alarms-high.md).
