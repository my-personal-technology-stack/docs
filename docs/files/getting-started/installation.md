# Run this repository

To work on the brick itself. To add it to a project, see
[Use in a project](reuse-in-another-project.md).

## Requirements

- Git
- Docker with Docker Compose 2.20 or later (`docker compose version`)

## Start

```bash
git clone https://github.com/my-personal-technology-stack/docs.git
cd docs
docker compose up -d --build
```

Open <http://localhost:8082>.

If the port is already used, create a `.env` file and change it:

```bash
cp .env.example .env
```

## Useful commands

| Command | Use |
|---|---|
| `docker compose ps` | See if the website is running |
| `docker compose logs -f docs` | Read the logs of Nginx |
| `docker compose up -d --build docs` | Rebuild after a change |
| `docker compose down` | Stop |
