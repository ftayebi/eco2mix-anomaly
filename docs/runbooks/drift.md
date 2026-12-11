# DriftDetected / InputDrift / PredictionDrift (warning)

**Means:** Evidently found that the last 7 days differ from the same weeks of earlier years (input drift: consumption and features; prediction drift: the model's z-scores).

**Likely causes:** a real event (cold wave, heat wave, holidays, strikes); a lasting change in consumption (new normal); corrupted or partial input data.

**Check**
- Open the latest Evidently report in `models/drift/reports/`.
- Grafana drift panels: is it one column or all? Since when?
- Rolling recall and false alarms per week (Grafana): has quality really dropped?

**Fix**
- Real short event: no action; the robust z-score handles it. Note the dates as a known event.
- Lasting change for several weeks and recall dropping: retrain with `POST /train`; the promote rule only keeps the new model if it is not worse.
- Corrupted data: see [data-quality-failed](data-quality-failed.md). Do not retrain on it.
