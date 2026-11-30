# W3Schools SQL Database

The [W3Schools SQL tutorial database](https://www.w3schools.com/sql/) recreated in PostgreSQL and packaged with Docker. The repository includes practice queries and notes.

[Original SQL script](archive/w3schools.sql)

## Database Schema

<img src="doc/er_model.png" alt="Entity-relationship diagram for the W3Schools database" width="100%">

## Getting Started

Start the Docker services from the repository root.

```sh
make up
```

Run `make help` to see the available commands.

### Option 1 — pgAdmin (Recommended)

Open pgAdmin in your browser, select the `w3schools` database, and open the Query Tool.

<img src="doc/pgadmin.png" alt="W3Schools database open in pgAdmin" width="70%">

### Option 2 — psql

From a configured `psql` session, connect to the `w3schools` database.

```text
\c w3schools
```

Run a sample query.

```sql
SELECT * FROM customers;
```

<img src="doc/psql.png" alt="Query results from the W3Schools database in psql" width="70%">