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



\## Assignment 3: VPS Deployment Experience



I deployed Campus Task Tracker on an iximiuz Labs Ubuntu 26.04 playground using the browser terminal.



\### Challenges and Solutions



\- Git was installed, but Docker was missing. I installed docker.io using apt and started the Docker service.

\- The Docker build displayed a legacy builder deprecation warning, but the image built successfully.

\- The first health request failed because the application was still starting. I retried after a short wait, and the endpoint returned {"status":"ok"}. Docker also reported the container as healthy.

\- To access the application from outside the VM, I published port 3000 with Docker and exposed it through iximiuz Labs with Public enabled and HTTPS disabled for the backend.

\- The generated HTTPS URL opened the application successfully. I added two tasks and marked one as completed.

\- The playground is temporary, so the deployment URL stops working when the session ends.



\### Lessons Learned



I learned how to clone a GitHub repository onto a remote Linux VM, build and run a Docker image, check container health, and expose an application through a public URL.

