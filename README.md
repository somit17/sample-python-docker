# sample-python-docker

A learning project for Docker. It runs a small Python app that connects to MySQL, using Docker Compose to start both containers together.

> **Note:** This project uses Python 3.9, which is end-of-life. It is kept on purpose as an example of an outdated image. Upgrade the base image before using this pattern for real work.

## What it does

`app/main.py` connects to a MySQL database, prints the server version and the current database name, then exits.

## Files

| File | Purpose |
|------|---------|
| `Dockerfile` | Builds the Python app image |
| `docker-compose.yml` | Runs MySQL and the app together |
| `app/main.py` | The Python app |
| `requirements.txt` | Python dependencies |
| `.env.example` | Template for the MySQL password |
| `install-kind.sh` | Separate experiment: installs kind (Kubernetes in Docker) |

## Run it

1. Copy the environment template and set your password:

   ```bash
   cp .env.example .env
   ```

2. Build and start everything:

   ```bash
   docker compose up --build
   ```

   You should see the app print the MySQL version and database name, then exit. MySQL keeps running.

3. Stop and clean up:

   ```bash
   docker compose down        # stop containers, keep data
   docker compose down -v     # stop containers and delete the MySQL data
   ```

## Concepts practiced

- Writing a Dockerfile (base image, layers, caching with `requirements.txt` first)
- Running multiple containers with Compose
- Service-to-service networking (`MYSQL_HOST=mysql`)
- Health checks and `depends_on` with `condition: service_healthy`
- Named volumes for persistent data
- Keeping secrets out of the image using `.env`

## Known issues / next steps

- Python 3.9 is end-of-life. Upgrade to `python:3.12-slim`.
- The `ports` mapping conflicts if you already run MySQL on port 3306.
- The app exits after one check. A web server (FastAPI or Flask) would make the container a long-running service.