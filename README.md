# Strapi Application

A headless CMS built with Strapi 5.31.3, containerized with Docker for easy deployment.

## Quick Start

### Local Development
```bash
npm install
npm run develop
```
Access at http://localhost:1337/admin

### Docker (Production)
```bash
docker build -t strapi-app .
docker compose up -d
```

### Docker (Development)
```bash
docker build -f Dockerfile.dev -t strapi-app-dev .
docker compose -f docker-compose.dev.yml up -d
```

## Project Structure

```
my-strapi/
├── src/api/          # Content types and API endpoints
├── config/           # Configuration files
├── public/uploads/   # Uploaded files
├── Dockerfile        # Production build (1.21GB)
├── Dockerfile.dev    # Development build (1.54GB)
└── docker-compose.yml
```

## Tech Stack

- Strapi 5.31.3
- Node.js 20-alpine
- SQLite (default)
- Docker & Docker Compose

## Content Types

- Article
- Author
- Car
- Category
- About
- Mentorx

## Available Commands

```bash
npm run develop     # Start dev server with hot-reload
npm run start       # Start production server
npm run build       # Build admin panel
```

## Docker Image Sizes

- Production: 1.21GB (multi-stage build)
- Development: 1.54GB (with dev dependencies)

## Environment Variables

Key variables in `.env`:
- `HOST`, `PORT`
- `APP_KEYS`, `API_TOKEN_SALT`
- `ADMIN_JWT_SECRET`, `JWT_SECRET`
- `DATABASE_CLIENT`, `DATABASE_FILENAME`

## API Access

- Admin: http://localhost:1337/admin
- API: http://localhost:1337/api

3. The `config/database.js` will automatically use these environment variables

### Switching to MySQL

1. Install MySQL client:
```bash
npm install mysql2
```

2. Update `.env` file:
```env
DATABASE_CLIENT=mysql
DATABASE_HOST=localhost
DATABASE_PORT=3306
DATABASE_NAME=strapi
DATABASE_USERNAME=strapi_user
DATABASE_PASSWORD=your_password
DATABASE_SSL=false
```

---

## First-Time Setup Checklist

- [ ] Install Node.js (v20+)
- [ ] Create Strapi project using `npx create-strapi-app`
- [ ] Navigate to project directory
- [ ] Run `npm run develop`
- [ ] Access admin panel at `http://localhost:1337/admin`
- [ ] Create admin user account
- [ ] Create your first content type
- [ ] Configure API permissions in Settings > Roles > Public
- [ ] Test API endpoints at `http://localhost:1337/api/<content-type>`
- [ ] Start building your application!

---

## Common Commands Reference

```bash
# Development
npm run develop          # Start with auto-reload

# Production
npm run build           # Build admin panel
npm run start           # Start production server

# Other
npm run console         # Open Strapi console
npm run strapi          # Run Strapi CLI commands
npm run deploy          # Deploy to Strapi Cloud
```

---

## Accessing Your API

Once your content types are created and permissions are set:

- **API Base URL**: `http://localhost:1337/api`
- **Example endpoints**:
  - GET all articles: `http://localhost:1337/api/articles`
  - GET single article: `http://localhost:1337/api/articles/1`
  - POST new article: `http://localhost:1337/api/articles`

---

## Troubleshooting

### Port Already in Use
If port 1337 is busy:
```bash
# Set custom port in .env
HOST=0.0.0.0
PORT=1338
```

### Database Connection Issues
- Check database credentials in `.env`
- Ensure database server is running
- Verify firewall settings

### Permission Errors
- Configure public/authenticated roles in Settings > Users & Permissions plugin
- Enable find/findOne actions for public access

---

## Additional Resources

- [Strapi Documentation](https://docs.strapi.io)
- [Strapi GitHub](https://github.com/strapi/strapi)
- [Strapi Community Discord](https://discord.strapi.io)
- [Strapi Tutorials](https://strapi.io/tutorials)

---

## Current Project Information

This project (`my-strapi-project`) is configured with:
- **Strapi Version**: 5.31.3
- **Database**: SQLite (better-sqlite3)
- **Node Engine**: >=20.0.0 <=24.x.x
- **Content Types**: Article, Author, Car, Category, Global, About, Mentorx

To run this project:
```bash
npm run develop
```

Admin panel: http://localhost:1337/admin
