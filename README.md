# Library Management Database

A MySQL relational database for the daily operations of a library: catalogue, members, staff, borrowing, fines and reservations. The repository holds the full schema with its constraints, realistic sample data, CRUD statements and fourteen reporting queries.

![Library database ERD](ERD%20diagram.png)

## Schema

Eight related tables:

| Table | Purpose | Notable columns |
|---|---|---|
| `AUTHORS` | Book authors | `author_id`, first and last name, biography, birth date |
| `CATEGORIES` | Subject categories | `category_id`, unique `category_name` |
| `BOOKS` | Catalogue | unique `isbn`, `total_copies`, `copies_available`, foreign keys to author and category |
| `MEMBERS` | Library members | unique `email`, `membership_status` (`active`, `suspended`, `expired`), `join_date` |
| `STAFF` | Employees who process loans | unique `email`, `role`, `hire_date` |
| `BORROWING_TRANSACTIONS` | One row per loan | `borrow_date`, `due_date`, `return_date`, `fine_amount`, `status` (`borrowed`, `returned`, `overdue`), foreign keys to member, book and staff |
| `FINES` | One fine per overdue loan | `amount`, `reason`, `payment_status` (`unpaid`, `paid`), `payment_date` |
| `RESERVATIONS` | Holds placed by members | `reservation_date`, `expiry_date`, `status` (`pending`, `fulfilled`, `cancelled`) |

## Integrity rules

- Every table has a primary key, and foreign keys connect the catalogue, the loan register, fines and reservations.
- `ON DELETE RESTRICT` on the referenced sides protects authors, categories, members, books and staff that still have records pointing at them, so borrowing history cannot be orphaned.
- `FINES.transaction_id` is `UNIQUE` and cascades from the transaction, which enforces a strict one-to-one link between a loan and its fine.
- `CHECK` constraints keep `publication_year` between 1000 and 2100, `copies_available` at zero or more, `total_copies` at one or more, and a fine `amount` above zero.
- `UNIQUE` on ISBN, member email, staff email and category name; `ENUM` for every status column; defaults for dates, counters and payment state.

## Sample data

The script seeds authors, categories, books, members, staff, loans (returned, still out and overdue), fines and reservations, then walks through the rest of the workflow:

- `INSERT` for a new author and a new member
- `UPDATE` on a loan, a book's copy counts, a member's status and a fine payment
- `DELETE` on a reservation and a member

Those demo statements change data, so run the script against a scratch database or a fresh `LibraryDB` when you are exploring.

## Reporting queries

Fourteen queries cover the reports a librarian needs:

1. Loans that are still out
2. Active members
3. Catalogue with author and category names
4. Borrowing history with member, book and fine
5. Unpaid fines with the member and the loan behind them
6. Borrow count per category
7. Top five borrowers
8. Total and unpaid fines per member
9. Stock levels and copies currently out
10. Fine statistics: average, minimum, maximum, total collected and count
11. Overdue loans with days overdue
12. Workload per staff member, using `LEFT JOIN` so employees with no loans still appear
13. Pending reservations
14. Books that were never borrowed, found with a `NOT IN` subquery

The overdue report measures lateness from a fixed reference date (`DATEDIFF('2024-05-12', due_date)`). Replace it with `CURDATE()` for live reporting.

## Run it

1. Install MySQL 8 or later.
2. Open MySQL Workbench or the `mysql` command-line client.
3. Run `Library Management System x.sql`. It creates the `LibraryDB` database, builds the tables, inserts the sample rows and runs the demo statements.
4. Run `USE LibraryDB;` and work through the reporting queries.

```sql
SOURCE /path/to/Library Management System x.sql;
```

## Repository contents

| File | Description |
|---|---|
| `Library Management System x.sql` | Schema, constraints, sample data, CRUD demo and reporting queries |
| `ERD diagram.png` | Entity-relationship diagram |

## Author

Mohamed Halmey - AI & Data Science student at Elsewedy University of Technology.
