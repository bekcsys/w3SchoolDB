# W3Schools SQL Database 

This repository creates a local copy of the [W3Schools SQL tutorial](https://www.w3schools.com/sql/) database. 
Original SQL: [`archive/w3schools.sql`](archive/w3schools.sql).

![W3Schools PostgreSQL database schema](doc/er_model.png)
![psql](doc/psql.png)
![PgAdmin](doc/pgadmin.png)

## How To run 
```sh
# Option 1: make up => open pgAdmin => query
make up
make help

#Option 2: psql => connect => query
psql 

\c w3schools

SELECT * FROM Customers # query
```
