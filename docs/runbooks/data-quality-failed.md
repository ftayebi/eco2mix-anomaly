# DataQualityFailed (critical)

**Means:** the `validate` task rejected the last batch; it was moved to `data/rejected/` and no prediction was made for it.

**Likely causes:** RTE sent incomplete or duplicated half-hours; a change in the RTE API format; negative or impossible values.

**Check**
```bash
ls -lt data/rejected/ | head
cat models/drift/latest.json
```
The validate log in Airflow (`batch_dag` → `validate`) lists the failed checks.

**Fix**
- Temporary RTE problem: wait for the next run; RTE usually corrects the day.
- Format change: adapt `src/data` and its tests, then re-run `batch_dag`.
- Never copy a rejected file back by hand without fixing the cause.
