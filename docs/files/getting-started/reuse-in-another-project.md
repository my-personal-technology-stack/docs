# Use in a project

## 1. Add the brick

The brick is installed by `bricks.sh`, from the
[new-project-start](https://github.com/my-personal-technology-stack/new-project-start)
repository. On Windows, use Git Bash.

For a new project:

```bash
bash bricks.sh new ../my-project --owner <github-owner> docs
```

For an existing project, with no uncommitted change:

```bash
bash bricks.sh add ../my-project docs
```

## 2. What is added

| File | Owner | Role |
|---|---|---|
| `docs/files/` | Project | Your pages |
| `docs/zensical.toml` | Project | Name, theme and navigation |
| `docs/Dockerfile` | Brick | Builds the website |
| `docs/compose.yml` | Brick | Docker Compose service |
| `docs/.dockerignore`, `docs/.gitignore` | Brick | Files to ignore |
| `.github/workflows/docs.yml` | Brick | Builds, tests and publishes the website |

- The files of the **brick** are replaced at each update: do not edit them.
- The files of the **project** are given once and never replaced.

The brick also adds a line in `docker-compose.yml`, the `docs` job in `ci.yml`, and
`DOCS_PORT` in `.env.example`.

## 3. Write pages

1. Create a Markdown file, for example `docs/files/guide.md`.
2. List it in the navigation, at the end of `docs/zensical.toml`:

    ```toml
    [[project.nav]]
    "Guide" = "guide.md"
    ```

3. Check the result:

    ```bash
    docker compose up -d --build docs
    ```

    Open <http://localhost:8082>.

A link to a page that does not exist stops the build. The error gives the page and the line.

## 4. Publish on GitHub Pages

In the settings of the repository: **Pages** > **Source** > **GitHub Actions**.

The next push on `main` publishes the website. Until this is done, the CI builds and tests
it, and shows a warning instead of publishing. On a free account, Pages requires a public
repository.

## Troubleshooting

| Symptom | Likely cause | Solution |
|---|---|---|
| `port is already allocated` | Another project uses the port 8082 | Set another `DOCS_PORT` in `.env` |
| `Aborted because --strict flag is set` | A broken link, shown just above in the log | Fix the link |
| A page is missing from the menu | It is not listed in `zensical.toml` | Add it to the navigation |
| `include` is not allowed in `docker-compose.yml` | Docker Compose is older than 2.20 | Update Docker |
| Warning `Website not published` | GitHub Pages is not enabled | See step 4 |
| The page does not change | The image was not rebuilt | Add `--build` to `docker compose up` |
