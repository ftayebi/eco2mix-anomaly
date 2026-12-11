# NoNewData (warning)

**Means:** no new half-hour was added to the processed data for 36 hours.

**Likely causes:** `batch_dag` paused or failing; RTE has not published a new complete day; `validate` rejected several batches in a row.

**Check**
```bash
./airflow.sh dags list-runs -d batch_dag | head
ls -lt data/rejected/ | head
grep BATCH_SOURCE .env
```
An Airflow failure e-mail usually arrives first if a task failed.

**Fix**
- Paused: unpause `batch_dag` in Airflow.
- Failed task: open its log in Airflow, fix, then *Clear* the run.
- Rejected batches: see [data-quality-failed](data-quality-failed.md).
