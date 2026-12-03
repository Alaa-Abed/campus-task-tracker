# Campus Task Tracker

A web application for organizing university assignments. Add tasks, mark them
as completed, filter by status, and delete them. Tasks persist in the same
browser using localStorage.

## Tech stack
- Node.js 24 using built-in modules; no external dependencies.
- HTML, CSS, and JavaScript.
- Docker and Docker Compose.

## Requirements
Install Git and Docker with Docker Compose. Keep Docker Desktop running on Windows.

## Get the project
    git clone https://github.com/Alaa-Abed/campus-task-tracker.git
    cd campus-task-tracker

## Run with Docker Compose
    docker compose up -d --build --wait

Open http://localhost:3000.

Check container status and logs:

    docker compose ps
    docker compose logs app

Stop and remove the Compose container and network:

    docker compose down

## Run with Docker directly
Use this as an alternative to Compose. Stop Compose first to free port 3000.

    docker build -t campus-task-tracker:1.0 .
    docker run -d --name campus-tracker -p 3000:3000 campus-task-tracker:1.0

If a container named campus-tracker already exists, remove it before running:

    docker rm campus-tracker

Stop and remove the container:

    docker stop campus-tracker
    docker rm campus-tracker

Remove the image when no longer needed:

    docker image rm campus-task-tracker:1.0

## Configuration
- Default application port: 3000.
- PORT can be set as an environment variable.
- Docker publishes host port 3000 to container port 3000.
- To use another host port, use -p 8080:3000 and open http://localhost:8080.
- No API keys, database, or .env file are required.
- Tasks are stored in browser localStorage, not on the server.
- Different browsers or origins have separate task lists.

## How to test
1. Open http://localhost:3000.
2. Add two assignments.
3. Mark one as completed and check the completed count.
4. Try Pending and Completed filters.
5. Refresh the page and verify the tasks remain.
6. Delete a task and verify it disappears.

Health endpoint: http://localhost:3000/health

Expected response:

    {"status":"ok"}

The Docker healthcheck requests this endpoint every 10 seconds.

## Run locally without Docker
Requires Node.js 24:

    node src/server.js

## Repository layout
- src/: application server and web interface.
- Dockerfile: non-root container with a healthcheck.
- docker-compose.yml: build and run configuration.
- docs/notes.md: technical lessons.
- docs/screenshots/: assignment evidence.

## Attribution
Created for OS Lab Assignment 2. No existing open-source application was
used as a base project.
