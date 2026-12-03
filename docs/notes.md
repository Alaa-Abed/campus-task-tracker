# Technical Notes

## Docker challenge
Docker commands initially failed because Docker Desktop could not start
its Linux engine with the older WSL installation. I updated WSL from an
administrator PowerShell window, shut down WSL, and started Docker Desktop.
After the engine was running, the image built successfully.

When switching to Compose, I stopped the previous container to free port 3000.
The application listens on 0.0.0.0 so it can receive traffic through Docker's
published port.

## Git and GitHub lesson
Git commands must be executed inside the repository directory. I also learned
to separate changes into meaningful commits and use a feature branch to keep
Docker work separate from main until it is ready for review.

## Design decisions
The server uses only Node.js built-in modules, so no dependency installation
is needed. The container runs as the node user. A health endpoint and Docker
healthcheck verify that the application responds.

Tasks are stored in browser localStorage. This keeps the project simple,
but task lists are specific to the browser and origin.
