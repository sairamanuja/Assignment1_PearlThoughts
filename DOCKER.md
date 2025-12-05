# Docker Setup - Development Mode

## Dockerfile

Simple development configuration with hot-reload enabled.

```dockerfile
FROM node:20-alpine
```
- Base image: Node.js 20 on Alpine Linux

```dockerfile
RUN apk add --no-cache build-base gcc autoconf automake libtool pkgconfig python3
```
- Installs build tools needed for native Node modules

```dockerfile
WORKDIR /app
```
- Sets working directory to /app

```dockerfile
COPY package*.json ./
RUN npm install
```
- Copies package files and installs all dependencies (including dev)

```dockerfile
COPY . .
```
- Copies application source code

```dockerfile
EXPOSE 1337
```
- Exposes port 1337 for Strapi

```dockerfile
CMD ["npm", "run", "develop"]
```
- Starts Strapi in development mode with hot-reload

---

## docker-compose.yml

Development setup with volume mounting for live code changes.

```yaml
services:
  strapi:
    build:
      context: .
```
- Builds image from Dockerfile in current directory

```yaml
    ports:
      - '1337:1337'
```
- Maps host port 1337 to container port 1337

```yaml
    environment:
      DATABASE_CLIENT: sqlite
      DATABASE_FILENAME: .tmp/data.db
```
- Uses SQLite database stored in .tmp folder

```yaml
      APP_KEYS: ...
      API_TOKEN_SALT: ...
      ADMIN_JWT_SECRET: ...
```
- Security keys for authentication and encryption

```yaml
    volumes:
      - .:/app
      - /app/node_modules
```
- Mounts source code for live reload
- Excludes node_modules to avoid host/container conflicts

```yaml
      - ./public/uploads:/app/public/uploads
      - strapi-data:/app/.tmp
```
- Persists uploaded files
- Persists database in named volume

---

## .dockerignore

Excludes files from Docker build context:

```
node_modules     # Reinstalled in container
.tmp, .cache     # Build artifacts
.env             # Sensitive data
*.db, *.sqlite   # Database files
logs, *.log      # Log files
.git             # Git history
```

---

## Usage

### Build and Run
```bash
docker build -t strapi-dev .
docker compose up -d
```

### View Logs
```bash
docker compose logs -f strapi
```

### Stop Container
```bash
docker compose down
```

### Rebuild After Changes
```bash
docker compose up -d --build
```

---

## Features

✅ **Hot Reload**: Code changes reflect immediately
✅ **Volume Mounted**: No rebuild needed for code changes
✅ **SQLite Database**: Simple setup, persisted in volume
✅ **All Dependencies**: Includes dev tools for development

---

## Access Application

- **Admin Panel**: http://localhost:1337/admin
- **API Endpoint**: http://localhost:1337/api

Create admin account on first visit.

---

## Image Size

Development image: **1.54GB**
- Includes all dependencies
- Build tools included
- Not optimized for production
