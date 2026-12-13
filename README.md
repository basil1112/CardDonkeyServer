# CardDonkeyServer

Server side scripting for Donkey Master using Node.js, Express, and Socket.IO.

## Run with Docker

Build and start the frontend and server containers from the repository root:

```sh
docker compose up --build
```

Open the frontend at <http://localhost:8081>. The server is also available at
<http://localhost:3000>, including its `/health` endpoint.

Docker Compose uses separate Dockerfiles for the server and frontend. The
frontend's Nginx server proxies Socket.IO connections to the server container.
Set `FRONTEND_ORIGINS` to a comma-separated list of frontend origins when
deploying to a different host.
