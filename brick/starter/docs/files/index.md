# __PROJECT_NAME__

Documentation of the
[__PROJECT_NAME__](https://github.com/__GITHUB_OWNER__/__PROJECT_NAME__) project.

<!-- Replace this page with the presentation of the project. -->

## Edit this documentation

1. Change or add a Markdown file in `docs/files/`.
2. List the new pages in the navigation, at the end of `docs/zensical.toml`.
3. Check the result on your machine:

    ```bash
    docker compose up -d --build docs
    ```

    The website is on <http://localhost:8082>.

A link to a page that does not exist stops the build, on your machine and in the CI.
