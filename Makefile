.PHONY: init run test down

install:
	docker compose run --rm app pipenv install --dev

init:
	docker compose up -d db
	docker compose run --rm app python -m project.db_init

run:
	docker compose run --rm app

test:
	docker compose run --rm app pipenv run pytest -v

clean:
	docker compose down -v
