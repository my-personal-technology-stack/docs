# Docs

Documentation brick: adds a documentation website to any project, on your machine and on
GitHub Pages. Built with [Zensical](https://zensical.org/), served by Nginx.

This repository uses its own brick: its website is the full documentation, in
[`docs/files/`](docs/files/index.md).

## Add it to a project

From the [new-project-start](https://github.com/my-personal-technology-stack/new-project-start)
folder, in Git Bash on Windows:

```bash
# New project
bash bricks.sh new ../my-project --owner <github-owner> docs

# Existing project
bash bricks.sh add ../my-project docs
```

Nothing has to be adapted afterwards. Details in
[Use in a project](docs/files/getting-started/reuse-in-another-project.md).

## Run this repository

Requirements: Git, Docker with Docker Compose 2.20 or later.

```bash
docker compose up -d --build
```

The website is on <http://localhost:8082>. To stop it: `docker compose down`

## Content of this repository

```
Docs/
├── docs/                     The brick: everything it needs is here
│   ├── Dockerfile            Builds the website. Versions of the tools
│   ├── compose.yml           Docker Compose service
│   ├── zensical.toml         Name, theme and navigation of the website
│   └── files/                Pages, in Markdown
├── brick/                    Tells bricks.sh what to copy into a project
├── .github/workflows/
│   ├── ci.yml                Entry point of the CI (not copied)
│   ├── cyber.yml             Security checks of this repository, from the cyber brick
│   ├── docs.yml              Builds, tests and publishes the website (copied)
│   └── version-tag.yml       Version tags, from the base
├── docker-compose.yml        Includes docs/compose.yml
└── .env.example              Version of this repository, port of the website
```

## Contributing

1. Create a branch from `develop`: `feature/`, `fix/`, `refactor/` or `doc/`.
2. Bump `VERSION` in `.env.example` in the first commit.
3. Open a Pull Request to `develop`.

The complete rules are in the
[Git conventions](https://github.com/my-personal-technology-stack/new-project-start/blob/main/docs/git-conventions.md).
