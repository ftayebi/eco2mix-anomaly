# Airflow users and roles

Each person or service gets its own Airflow user with the smallest role it needs,
instead of everyone sharing the default admin account.

| Username      | Role   | Used by              | Can do                                          |
|---------------|--------|----------------------|-------------------------------------------------|
| `admin`       | Admin  | project owner        | everything, incl. users, roles, connections     |
| `operator`    | User   | daily work in the UI | view, trigger, pause/unpause, clear DAG runs    |
| `viewer`      | Viewer | demos, reviewers     | read-only                                       |
| `api_service` | User   | FastAPI (`POST /train`) | trigger `retrain_dag` through the REST API   |

The API reads its credentials from `AIRFLOW_API_USER` / `AIRFLOW_API_PASSWORD` in `.env`.

## Create the users (after `docker compose up -d`)

Passwords are typed without echo and never stored in the shell history.

```bash
read -s "PW?Password: "; echo
./airflow.sh users create --username viewer --firstname Read --lastname Only \
  --email viewer@example.com --role Viewer --password "$PW"
unset PW
```

Repeat with `--username operator --role User`. For `api_service`, use the password
from `AIRFLOW_API_PASSWORD` in `.env`. Each user needs a different e-mail address.

## Known issue (Airflow 2.11)

`airflow users reset-password` fails with a SQLAlchemy error. To change a password,
delete the user and create it again with the same username.

## MLflow UI login (Nginx basic auth)

MLflow has no login of its own, so Nginx asks for one on port 5000.
Internal services (api, trainer, Airflow tasks) talk to `http://mlflow:5000`
inside the Docker network and are not affected.

Create the password file once (it is gitignored):

```bash
read -s "PW?MLflow UI password: "; echo
printf "mlflow:%s\n" "$(openssl passwd -apr1 "$PW")" > docker/nginx/.htpasswd
unset PW
docker compose up -d nginx
```

A script on the host that uses `http://localhost:5000` sends the login with
`MLFLOW_TRACKING_USERNAME=mlflow` and `MLFLOW_TRACKING_PASSWORD=...`.
