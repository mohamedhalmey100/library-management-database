# Library Management Database

A MySQL relational database project for managing the daily operations of a library. It includes a normalized schema, referential-integrity rules, realistic sample data, CRUD operations, and reporting queries.

## Database Modules

- Authors and book categories
- Books, editions, and inventory availability
- Members and membership status
- Library staff
- Borrowing and return transactions
- Reservations
- Fines and payment status

## Data Model

The database contains seven related tables connected through primary and foreign keys. Constraints are used to protect data quality, including unique ISBN and email values, valid copy counts, controlled status values, and cascading fine deletion.

![Library database ERD](ERD%20diagram.png)

## SQL Concepts Demonstrated

- Database and table creation
- Primary and foreign keys
- `CHECK`, `UNIQUE`, `DEFAULT`, and `ENUM` constraints
- One-to-many and one-to-one relationships
- Seed data
- `INSERT`, `UPDATE`, and `DELETE` operations
- Multi-table `JOIN` queries
- Aggregation and operational reports

## Run the Project

1. Install MySQL 8 or later.
2. Open MySQL Workbench or the MySQL command-line client.
3. Run `Library Management System x.sql`.
4. Select the generated `LibraryDB` database and explore the included queries.

Command-line example:

```sql
SOURCE /path/to/Library Management System x.sql;
```

## Repository Contents

- `Library Management System x.sql` - schema, sample records, CRUD statements, and analysis queries
- `ERD diagram.png` - entity-relationship diagram

## Author

Mohamed Halmey - AI & Data Science student at Elsewedy University of Technology.
