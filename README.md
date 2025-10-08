# mobiletic - HelpDesk Test

## ⚙️ Étapes d'installation
```bash
cp .env.example .env
docker compose -p help-desk-api -f docker/local/docker-compose.yml --env-file .env up -d --build
# make sure mysql container is ready before running the migration
docker exec -it help-desk-api-app-1 bash -c 'php artisan key:generate && php artisan migrate && php artisan optimize'
```