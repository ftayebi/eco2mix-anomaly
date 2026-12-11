# ApiHighErrorRate (critical)

**Means:** more than 5% of API requests returned a 5xx server error over 5 minutes. 4xx (bad input, API key) are not counted.

**Likely causes:** MLflow or the model registry unreachable; Airflow unreachable for `POST /train`; a bug in a new release; missing data files.

**Check**
```bash
docker compose logs api --tail 100 | grep -i "error\|traceback"
docker compose ps
```
Grafana: API panels (requests by status code, latency).

**Fix**
- Restart a failing dependency (`docker compose up -d mlflow airflow-webserver`).
- If a new release caused it, roll back and rebuild the api image.
- If ApiDown fires too, follow [api-down](api-down.md) first (Alertmanager then holds this alert back).
