COMPOSE=docker compose
SERVICE=web

.PHONY: up down build shell logs migrate makemigrations createsuperuser test lint format collectstatic

up:
	$(COMPOSE) up -d

down:
	$(COMPOSE) down

build:
	$(COMPOSE) build

logs:
	$(COMPOSE) logs -f

shell:
	$(COMPOSE) exec $(SERVICE) bash

migrate:
	$(COMPOSE) exec $(SERVICE) python manage.py migrate

makemigrations:
	$(COMPOSE) exec $(SERVICE) python manage.py makemigrations

createsuperuser:
	$(COMPOSE) exec $(SERVICE) python manage.py createsuperuser

collectstatic:
	$(COMPOSE) exec $(SERVICE) python manage.py collectstatic --noinput


test:
	$(COMPOSE) exec $(SERVICE) pytest


lint:
	$(COMPOSE) exec $(SERVICE) flake8 .

format:
	$(COMPOSE) exec $(SERVICE) black . && $(COMPOSE) exec $(SERVICE) isort .

restart:
	$(COMPOSE) down && $(COMPOSE) up -d --build

clean:
	$(COMPOSE) down -v
