.PHONY: proto-gen up down db-migrate db-reset logs

proto-gen:
	buf generate

up:
	docker-compose up -d

down:
	docker-compose down

db-migrate:
	docker-compose exec -T postgres psql -U hambahub -d hambahub -f /docker-entrypoint-initdb.d/V001__extensions_and_identity.sql

db-reset:
	docker-compose down -v
	docker-compose up -d postgres
	sleep 10
	$(MAKE) db-migrate

logs:
	docker-compose logs -f
