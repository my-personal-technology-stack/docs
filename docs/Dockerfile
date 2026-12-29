# Documentation website: built by Zensical, served by Nginx.
#
# Everything this image needs is in the folder of this file (docs/), so the
# brick works the same way in any project:
#   docker build docs

# Versions of the tools. This is the only place where they are written:
# Docker Compose and the CI both build this file.
ARG PYTHON_VERSION=3.12-slim
ARG NGINX_VERSION=1.30-alpine
ARG ZENSICAL_VERSION=0.0.73

# --- Step 1: build the website -------------------------------------------------
FROM python:${PYTHON_VERSION} AS build

# An ARG written before the first FROM must be repeated to be visible in a step.
ARG ZENSICAL_VERSION

WORKDIR /docs

# Installed before copying the pages: when only a page changes, Docker reuses
# this step and the build takes a few seconds.
RUN pip install --no-cache-dir "zensical==${ZENSICAL_VERSION}"

COPY zensical.toml ./
COPY files/ ./files/

# --strict: a broken link or a missing page stops the build.
# test -s: the home page must exist and not be empty.
RUN zensical build --clean --strict && test -s site/index.html

# --- Step 2: serve the website -------------------------------------------------
# Python and the sources are not in the final image, only the website.
FROM nginx:${NGINX_VERSION}

# Remove the welcome page of Nginx: without this, an empty website would still
# answer "200 OK" and the tests would pass.
RUN rm -rf /usr/share/nginx/html/*

COPY --from=build /docs/site /usr/share/nginx/html

# For information: the port is opened by compose.yml.
EXPOSE 80
