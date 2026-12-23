# Store_database

A MySQL store database built from a 3NF ER diagram, with sample data and ten example queries.

| File | Contents |
|---|---|
| `3NF.drawio.pdf` | ER diagram |
| `Store.sql` | Tables and sample data |
| `queries.sql` | Ten queries, with corrections to the originals noted |
| `Quires.docx` | Original assignment with screenshots |

## Run it

Written for MySQL and tested on MariaDB 12.3. `Store.sql` creates a database named `store_database`. Running it again drops and reloads its tables.

```
mysql -u root -p < Store.sql
mysql -u root -p --table < queries.sql
```

## Known limits

- The data is made up. Three employees have dates that do not fit together: 4006 and 4008 have a salary start before their hire date, and 4007 has a salary end before its start.
- `INV_PRODUCT` has no quantity or price, so invoice totals cannot be checked against products.
