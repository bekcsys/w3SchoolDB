# W3Schools SQL practice database

Local PostgreSQL copy of the W3Schools sample database. The original MySQL dump, `w3schools.sql`, is unchanged. `init/01_w3schools.sql` is the PostgreSQL load script and runs only when the database volume is empty.

## Start

```sh
docker compose up -d
```

## psql

```sh
docker compose exec -it postgres psql -U w3schools -d w3schools
```

Inside psql:

```text
\dt
SELECT ProductName, Price FROM Products;
```

## pgAdmin

Open http://127.0.0.1:5050

| | |
| --- | --- |
| Email | `admin@w3schools.local` |
| Password | `admin` |

The W3Schools server is already registered and connects to `postgres:5432` on the Compose network. It uses a password file, so pgAdmin does not ask for the database password.

| | pgAdmin (inside Docker) | Client on this PC |
| --- | --- | --- |
| Host | `postgres` | `localhost` |
| Port | `5432` | `5432` (or `POSTGRES_PORT` in `.env`) |
| Database | `w3schools` | `w3schools` |
| User | `w3schools` | `w3schools` |
| Password | `w3schools` | `w3schools` |

Ports and passwords come from `.env`. Copy `.env.example` if you need a fresh file. Passwords must not contain `:` or `\`. PostgreSQL keeps the user and password from the first time its volume is created. pgAdmin keeps its login from the first time its volume is created. Edit `.env` before reseeding if you want a new database password.

## Reset and reseed this database

This removes only the PostgreSQL volume, then loads `init/01_w3schools.sql` again. pgAdmin settings are kept. Anything you changed in the database is deleted.

```sh
docker compose stop postgres
docker compose rm -f postgres
docker volume rm w3schools_postgres_data
docker compose up -d
```

To wipe pgAdmin as well:

```sh
docker compose down -v
docker compose up -d
```
