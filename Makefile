.PHONY: restore

# Replaces the local databases with copies of production's, under their prod names.
# --force closes open connections; --no-owner/--no-acl because prod roles don't exist here.
restore: restore-dashboard restore-dashboard-backend restore-dashboard-backend-prod

restore-%:
	docker compose exec -T db dropdb -U postgres --force --if-exists $(subst -,_,$*)
	dokku postgres:export $* | docker compose exec -T db pg_restore -U postgres --no-owner --no-acl -C -d postgres
