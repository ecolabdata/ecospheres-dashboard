# ecospheres-dashboard

Deploys a Superset instance on dokku.

This uses a dedicated postgres DB for superset, identified by `DATABASE_URL`.

Two other DBs are managed by `ecospheres-dashboard-backend` and backed up by `cli.py`:
- `DOKKU_POSTGRES_AQUA_URL`: demo
- `DOKKU_POSTGRES_BLACK_URL`: prod


```shell
dokku postgres:create dashboard
dokku postgres:link dashboard dashboard # internal data, this app
dokku postgres:link dashboard-backend dashboard # business data, managed by ../ecospheres-dashboard-backend
dokku config:set SUPERSET_CONFIG_PATH=/app/superset_config.py FLASK_APP=superset
```

## Python & dependencies

Dependencies are managed with [uv](https://docs.astral.sh/uv/) (`pyproject.toml` + `uv.lock`), and the dokku buildpack installs from `uv.lock`. The Python version in `.python-version` must be one supported by the pinned Superset release.

## Local environment

`docker compose` runs superset (built from `uv.lock`, Procfile command), redis and a postgres holding local copies of the three prod DBs under their prod names and hostnames, so the connections stored in superset work unchanged.

```shell
SECRET_KEY=$(dokku config:get dashboard SECRET_KEY) docker compose up -d
make restore # replaces the local DBs with copies of dashboard, dashboard-backend and dashboard-backend-prod
```

`SECRET_KEY` must be prod's: superset encrypts the stored connection passwords with it. Superset is on http://localhost:8088, log in with your prod account.
