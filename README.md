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
