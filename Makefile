COMPOSE = docker compose

.DEFAULT_GOAL := help

.PHONY: help up psql down logs reset reset-all

help: ## Show targets and connection details
	@awk 'BEGIN {FS = ":.*## "} /^[a-zA-Z0-9_-]+:.*## / {printf "  %-12s %s\n", $$1, $$2}' $(MAKEFILE_LIST)
	@printf '\n'
	@printf '%s\n' 'pgAdmin   http://127.0.0.1:5050'
	@printf '%s\n' 'Login     admin@w3schools.local / admin'
	@printf '%s\n' 'Browser   host postgres, port 5432 (already registered)'
	@printf '%s\n' 'This PC   localhost:5432  database w3schools  user w3schools  password w3schools'
	@printf '\n'
	@printf '%s\n' 'The database loads from init/01_w3schools.sql the first time its volume is created.'
	@printf '%s\n' 'Original MySQL dump: archive/w3schools.sql'
	@printf '\n'
	@printf '%s\n' 'Try:'
	@printf '%s\n' '  \dt'
	@printf '%s\n' '  SELECT ProductName, Price FROM Products;'

up: ## Start Postgres and pgAdmin
	$(COMPOSE) up -d

psql: ## Open psql in the w3schools database
	$(COMPOSE) exec -it postgres psql -U w3schools -d w3schools -P pager=off

down: ## Stop Postgres and pgAdmin
	$(COMPOSE) down

logs: ## Follow container logs
	$(COMPOSE) logs -f --tail=100

reset: ## Delete only the practice database and load it again
	$(COMPOSE) stop postgres
	$(COMPOSE) rm -f postgres
	docker volume rm w3schools_postgres_data
	$(COMPOSE) up -d

reset-all: ## Delete the database and pgAdmin data, then start again
	$(COMPOSE) down -v
	$(COMPOSE) up -d
