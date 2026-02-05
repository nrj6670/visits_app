
# Docker Multi-Container Communication Example

> This project demonstrates a simple Node.js application communicating with a Redis server using Docker multi-container setup.

## Project Structure

- **index.js**: Node.js Express app that tracks visits using Redis.
- **Dockerfile**: Builds the Node.js app image.
- **docker-compose.yml**: Defines services for Node.js and Redis containers.
- **package.json**: Lists dependencies and start script.

## Features

- Tracks the number of visits to the web app using Redis.
- Demonstrates inter-container communication in Docker.

## Prerequisites

- Docker & Docker Compose installed

## Setup & Usage

### Build and Start Containers

```sh
docker compose up
```

### Stop Containers

```sh
docker compose down
```

### Access the App

- Open your browser and go to [http://localhost:4001](http://localhost:4001)
- You will see the number of visits incrementing on each refresh.

## Architecture

```mermaid
graph TD
        User -->|HTTP| NodeApp[Node.js App]
        NodeApp -->|Redis Protocol| RedisServer[Redis Server]
```

## Docker Compose Services

```yaml
version: "3"
services:
    redis-server:
        image: "redis"
    node-app:
        build: .
        ports:
            - "4001:8081"
```

## Dockerfile

```dockerfile
FROM node

WORKDIR /usr/app

COPY ./package.json .
RUN npm install

COPY . .

CMD ["npm", "start"]
```

## Node.js App (index.js)

```javascript
const express = require('express');
const redis = require('redis');

const app = express();
const client = redis.createClient({
    host: "redis-server", // name of service container
    port: 6379
});
client.set('visits', 0);

app.get('/', (req, res) => {
    client.get('visits', (err, visits) => {
        res.send('Number of visits is ' + visits);
        client.set('visits', parseInt(visits) + 1);
    });
});

app.listen(8081, () => {
    console.log('Listening on port 8081');
});
```

## package.json

```json
{
    "dependencies": {
        "express": "*",
        "redis": "2.8.0"
    },
    "scripts": {
        "start": "node index.js"
    }
}
```