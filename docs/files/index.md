# Documentation brick

This brick adds a documentation website to a project. The pages are written in Markdown,
built by [Zensical](https://zensical.org/) and served by Nginx.

It runs with one command on your machine, and is published on GitHub Pages from `main`.

## Pages

- [Use in a project](getting-started/reuse-in-another-project.md): add the brick, write
  pages, publish them
- [Run this repository](getting-started/installation.md): work on the brick itself
- [Architecture](overview/architecture.md): how it works, and why
- [Updates](maintenance/updates.md): change a version, release the brick

## Quick start

```bash
docker compose up -d --build
```

Open <http://localhost:8082>. To stop the website: `docker compose down`
