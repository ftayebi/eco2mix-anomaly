# FalseAlarmsHigh (warning)

**Means:** too many non-holiday days are flagged as anomalies per week (rolling): the model raises false alarms.

**Likely causes:** drift (see [drift](drift.md)); `k` too low for the current noise level; a real event not yet in the reference file.

**Check**
- Grafana: anomalies per week and drift panels.
- Are the flagged days explained by weather or events?

**Fix**
- Real event: add it to the reference events.
- Lasting change: retrain with `POST /train`.
- Too sensitive: compare `k` values with `src/models/compare.py` before changing it.
