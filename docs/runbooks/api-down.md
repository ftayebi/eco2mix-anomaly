# ApiDown (critical)

**Means:** Prometheus cannot scrape any API container for 1 minute. Predictions and `POST /train` are unavailable.

**Likely causes:** the api container crashed or was stopped; the model could not be loaded at start-up; out of memory.

**Check**
```bash
docker compose ps api
docker compose logs api --tail 100
```

**Fix**
- Restart: `docker compose up -d api`
- If it crashes at start-up because the model cannot be loaded, check MLflow (`docker compose ps mlflow`) and that a model has the alias `@champion`.
- If the last change broke it, roll back the commit and rebuild: `docker compose up -d --build api`
