# NewChampion (info)

**Means:** `retrain_dag` promoted a new model: it now has the alias `@champion` in the MLflow registry and the API uses it.

**Check**
- MLflow: experiment `grid-anomaly-detection`, latest run with tag `decision=promoted`: recall and false alarms per week compared with the previous champion.

**Fix (only if the new model behaves badly)**
- Roll back: in MLflow, move the alias `@champion` back to the previous version, then `docker compose restart api`.
