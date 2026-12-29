# Updates

## Know when to update

The [cyber](https://github.com/my-personal-technology-stack/cyber) brick checks the image of
this repository on every push, and every Monday on `main`. If the check `cyber` becomes red,
the tables on the page of the run give the packages to update. Most of the time, a newer
version of Nginx is enough.

## Change the version of a tool

The versions of Python, Nginx and Zensical are at the top of `docs/Dockerfile`, and nowhere
else.

1. Create a branch from `develop`, and bump `VERSION` in `.env.example`.
2. Change the version in `docs/Dockerfile`.
3. Rebuild and look at the website:

    ```bash
    docker compose up -d --build docs
    ```

4. Commit, push, and open a Pull Request to `develop`.

Make this change in this repository, not in a project: the next update of the brick would
overwrite it.

## Release the brick

1. Merge `develop` into `main` with a Pull Request. The tag and the Release are created.
2. The new version is available: `bricks.sh` takes the latest release by default.

| Change | Version |
|---|---|
| Projects must change something by hand after the update | Major |
| New capability | Minor |
| Fix | Patch |

## Update a project

In the project, on a dedicated branch:

```bash
bash ../new-project-start/bricks.sh add . docs
git add --all
git diff --staged
```

Your pages and `zensical.toml` are not touched. The installed version is in `.bricks`.

## From 1.x to 2.0

Version 2.0 changes the location of the files. In a project that copied the 1.x files by
hand:

| Before | After |
|---|---|
| `files/*.md` or `docs/files/*.md` | `docs/files/*.md` |
| `files/zensical.toml` | `docs/zensical.toml`, with `docs_dir = "files"` |
| `docker/`, `docs/docker/` | Deleted, replaced by `docs/Dockerfile` |
| Versions in `.env` or `.env.tools` | Deleted, now in `docs/Dockerfile` |
| `docker compose --env-file .env.tools up` | `docker compose up -d --build` |

The complete steps are in
[Starting a project](https://github.com/my-personal-technology-stack/new-project-start/blob/main/docs/starting-a-project.md#move-an-existing-project-to-the-bricks).
