# ModelRecallLow (warning)

**Means:** the rolling recall on known reference events (weekday holidays, 365 days) is below its threshold: the model misses real anomalies.

**Likely causes:** a lasting change in consumption; the seasonal model is out of date; new reference events not yet in `config/reference_events_manual.csv`.

**Check**
- Grafana: rolling recall and drift panels over the last weeks.
- MLflow: metrics of the current `@champion` run.

**Fix**
- Retrain with `POST /train`. The promote rule keeps the new model only if recall does not drop and false alarms rise by at most 10%.
- If recall stays low, add the new events to the reference file and compare detectors and `k` with `src/models/compare.py`.
