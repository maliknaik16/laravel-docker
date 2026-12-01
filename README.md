# Laravel Docker
The docker configuration for Laravel with images of Nginx, PHP, PostgreSQL, and MySQL.

The application uses PHP 8.4 in Docker. Install PHP dependencies with
`docker compose run --rm php composer install`.

For frontend builds, use Node.js 20.19+ or 22.12+ within a supported Node.js
release line. Run `npm ci` and `npm run prod` to build the Vite assets.
