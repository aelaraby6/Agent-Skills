---
name: dockerize
description: Use when the user asks to containerize a backend service, write or improve a Dockerfile or docker-compose file, or fix container build or runtime problems.
---

# Dockerize

## Steps
1. Detect the language, runtime version, package manager, build step, and start command.
2. Write a multi-stage Dockerfile: build stage, then a small runtime stage.
3. Add a `.dockerignore` (node_modules, .git, .env, build artifacts).
4. Add docker-compose only if the service needs a database or other services.
5. Build and run it to check, if tools are available.

## Rules
- Pin base image versions. Avoid `latest`.
- Copy dependency manifests first so the install layer is cached.
- Run as a non-root user.
- Never bake secrets into the image. Pass them as environment variables at runtime.
- Add a HEALTHCHECK when the service exposes an endpoint.
- Keep the final image small. Do not ship dev tools or source you do not need.