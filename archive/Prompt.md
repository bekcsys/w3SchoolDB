Set up the W3Schools SQL practice database locally using Docker Compose. The source `.sql` file is already in the current folder. Use that file as the source of truth. Do not download or clone the GitHub repository.

Implement the setup in this folder, not just a set of instructions.

1. Inspect the existing `.sql` file to identify its SQL dialect and check that it contains the table definitions and sample data. If it already works with PostgreSQL, use it directly. If not, leave the original untouched and create a PostgreSQL-compatible copy in `init/`. Preserve the data, IDs, and relationships.

2. Keep W3Schools practice queries easy to copy and run. For example, `SELECT ProductName, Price FROM Products;` should work without double quotes. Use lowercase, unquoted PostgreSQL identifiers where conversion is needed.

3. Create a `compose.yaml` with two services, `postgres` and `pgadmin`. Name the database `w3schools`. Bind PostgreSQL to `127.0.0.1:5432` and pgAdmin to `127.0.0.1:5050` by default, with host ports configurable in `.env`. Provide `.env.example` and keep `.env` out of Git.

4. Make `docker compose up -d` initialize the schema and load the data automatically on the first run. Use named volumes so the database and pgAdmin settings persist. Normal restarts should not reload the SQL or overwrite my work. Document how to reset just this practice database and reseed it.

5. Pre-register the PostgreSQL server in pgAdmin if practical. Document the pgAdmin login and database connection settings. From pgAdmin, connect to `postgres:5432`. From a client installed directly on my PC, connect to `localhost` on the published PostgreSQL port.

6. Add a short README with the startup command, the exact `docker compose exec` command to open `psql` without installing it on my PC, and the pgAdmin URL. Include `\dt` and a sample query so I can test both interfaces.

7. If Docker is available, start the stack and verify that the expected tables load, their row counts match the source file, and a JOIN returns results. If you cannot start Docker, state what remains untested.

Finish by showing me the exact startup command, the exact terminal command for `psql`, and the pgAdmin URL.