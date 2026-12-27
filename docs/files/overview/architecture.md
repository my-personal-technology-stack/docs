# Architecture

## From the page to the website

1. Docker receives the content of `docs/`, filtered by `docs/.dockerignore`.
2. A Python image installs Zensical and turns the Markdown pages into a website.
3. The website is copied into an Nginx image. Python and the sources stay out of it.
4. Nginx serves the website on port 80, open on `DOCS_PORT` on your machine.

## In the CI

The workflow `docs.yml` has two jobs:

| Job | When | What it does |
|---|---|---|
| `build` | Every push | Builds the image, starts it, checks that the website responds |
| `deploy` | Push on `main`, with GitHub Pages enabled | Publishes the website |

The published website is taken from the container that was just tested. Your machine, the CI
and GitHub Pages therefore use the same result.

## Design choices

| Choice | Reason |
|---|---|
| Everything is in `docs/` | The brick fits in any project without changing a path |
| Versions of the tools only in the Dockerfile | They used to be in two files, to keep synchronized by hand |
| The CI builds with Docker, not with Python | Only one way to build the website, so only one to maintain |
| No `container_name`, variable port | Several projects can run at the same time |
| `--strict` build | A broken link is found before the reader finds it |
| Nginx welcome page removed | An empty website would otherwise look like a working one |
| GitHub Pages checked before publishing | A new project does not fail on its first push |

## Files of the brick

The `brick/` folder tells `bricks.sh` what to copy into a project. Its content is explained
in [Creating a brick](https://github.com/my-personal-technology-stack/new-project-start/blob/main/docs/creating-a-brick.md).
