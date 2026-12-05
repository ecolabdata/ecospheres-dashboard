# ecospheres-dashboard

Deploys a Superset instance on dokku.

This uses a dedicated postgres DB for superset, identified by `DATABASE_URL`.

Another DB is used and managed by `ecospheres-dashboard-backend`, identified in this project by `DOKKU_POSTGRES_AQUA_URL`.


```shell
dokku postgres:create dashboard
dokku postgres:link dashboard dashboard # internal data, this app
dokku postgres:link dashboard-backend dashboard # business data, managed by ../ecospheres-dashboard-backend
dokku config:set SUPERSET_CONFIG_PATH=/app/superset_config.py FLASK_APP=superset
```

## Python & dependencies

Dependencies are managed with [uv](https://docs.astral.sh/uv/) (`pyproject.toml` + `uv.lock`), and the dokku buildpack installs from `uv.lock`. The Python version in `.python-version` must be one supported by the pinned Superset release.

To bump superset, edit `pyproject.toml` and run `uv lock`.
