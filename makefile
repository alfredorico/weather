.PHONY: rails console test migrate setup

bundle:
	docker-compose run --rm app bundle $(filter-out $@,$(MAKECMDGOALS))

# Rails commands
rails:
	docker-compose run --rm app bin/rails $(filter-out $@,$(MAKECMDGOALS))

# Common shortcuts
console:
	docker-compose run --rm app bin/rails console

test:
	docker-compose run --rm app bin/rails test

migrate:
	docker-compose run --rm app bin/rails db:migrate

pg:
	docker-compose exec db psql -U postgres

shell:
	docker-compose run --rm app bash

# Project setup
setup:
	docker-compose build --no-cache
	docker-compose run --rm app bin/setup --skip-server
	docker-compose run --rm -e RAILS_ENV=test app bin/rails db:create

rspec:
	docker-compose run --rm app bundle exec rspec $(filter-out $@,$(MAKECMDGOALS))

up:
	docker-compose up

down:
	docker-compose down

restart:
	docker-compose restart

assets:
	docker-compose run --rm app bin/rails assets:precompile

# Catch-all rule for arguments
%:
	@:
