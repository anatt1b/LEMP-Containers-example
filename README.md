# LEMP Container Example

A three-container application (Frontend + Backend + Database) built with Docker and deployed to an Azure VM.

## Architecture

```
Browser → Nginx (port 80) → Flask/Gunicorn (port 8000) → MySQL
```

- **Frontend:** Nginx serves static files and proxies `/api` requests to the backend
- **Backend:** Python Flask + Gunicorn
- **Database:** MySQL 8.4

## Project Structure

```
lemp-containers/
├── backend/
│   ├── app.py
│   ├── requirements.txt
│   └── Dockerfile
├── frontend/
│   ├── index.html
│   ├── nginx.conf
│   └── Dockerfile
├── db/
│   └── init/
│       └── init.sql
├── .env.example
├── docker-compose.dev.yml
└── docker-compose.prod.yml
```

## API Routes

| Route | Description |
|---|---|
| `/` | Static frontend |
| `/api` | Greeting from MySQL |
| `/api/health` | Backend health check |
| `/api/time` | Server time from MySQL (`SELECT NOW()`) |

## Running Locally

**Requirements:** Docker + Docker Compose

1. Clone the repo:
   ```bash
   git clone https://github.com/anatt1b/lemp-containers
   cd lemp-containers
   ```

2. Create the `.env` file:
   ```bash
   cp .env.example .env
   # Edit .env with your own values
   ```

3. Start:
   ```bash
   docker compose -f docker-compose.dev.yml --env-file .env up --build -d
   ```

4. Open in browser: `http://127.0.0.1:8080`

5. Stop:
   ```bash
   docker compose -f docker-compose.dev.yml down
   ```

## Build and Push to Docker Hub

```bash
set -a && source .env && set +a
docker login

# Backend
docker build -f backend/Dockerfile -t $DOCKERHUB_USERNAME/lemp-backend:1.0.0 .
docker tag $DOCKERHUB_USERNAME/lemp-backend:1.0.0 $DOCKERHUB_USERNAME/lemp-backend:latest
docker push $DOCKERHUB_USERNAME/lemp-backend:1.0.0
docker push $DOCKERHUB_USERNAME/lemp-backend:latest

# Frontend
docker build -f frontend/Dockerfile -t $DOCKERHUB_USERNAME/lemp-frontend:1.0.0 .
docker tag $DOCKERHUB_USERNAME/lemp-frontend:1.0.0 $DOCKERHUB_USERNAME/lemp-frontend:latest
docker push $DOCKERHUB_USERNAME/lemp-frontend:1.0.0
docker push $DOCKERHUB_USERNAME/lemp-frontend:latest
```

## Deploy to Azure VM

1. Transfer files to the VM:
   ```bash
   scp -i ~/.ssh/id_ed25519 .env azureuser@VM_IP:/opt/lemp/.env
   scp -i ~/.ssh/id_ed25519 docker-compose.prod.yml azureuser@VM_IP:/opt/lemp/docker-compose.yml
   scp -i ~/.ssh/id_ed25519 db/init/init.sql azureuser@VM_IP:/opt/lemp/db/init/init.sql
   ```

2. On the VM:
   ```bash
   cd /opt/lemp
   docker compose --env-file .env pull
   docker compose --env-file .env up -d
   ```

## Environment Variables

Copy `.env.example` to `.env` and fill in your values:

```bash
DOCKERHUB_USERNAME=your_dockerhub_username
MYSQL_ROOT_PASSWORD=strong_password
DB_HOST=db
DB_USER=appuser
DB_PASSWORD=changeme
DB_NAME=appdb
```

