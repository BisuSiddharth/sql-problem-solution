# SQL Practice

A folder of SQL problems where each file is a small real-world situation. The goal is not to memorise syntax but to read a situation, work out what data is involved, and design tables and queries that solve it.

## Setup

- **Database:** MariaDB (running locally)
- **Editor:** VS Code with the SQLTools and SQLTools MySQL/MariaDB Driver extensions
- **Connection:** `local-mariadb`, saved in `.vscode/settings.json` (password is asked on connect)
- **Database used:** `Practice`

## Folder layout

```
sql/
├── .vscode/
│   └── settings.json     # SQLTools connection
├── README.md
├── sql1.sql              # Problem 1
├── sql2.sql              # Problem 2
└── sql3.sql              # Problem 3
```

Add one file per problem and name it clearly if you like, for example `04_library_system.sql`.

## How to run a file

1. Click **Connect** in the bottom status bar and choose `local-mariadb`.
2. Open the `.sql` file.
3. Press `Ctrl+A` to select everything, then `Ctrl+E` twice to run it.
4. To run only one statement, put the cursor on it (nothing selected) and press `Ctrl+E` twice.

Every statement must end with `;`.

## How to approach each problem

1. **Read the situation.** Write down in plain words what is being described (a shop, a school, a hospital).
2. **Find the entities.** The nouns usually become tables (students, courses, orders).
3. **Find the relationships.** Decide whether each link is one-to-one, one-to-many or many-to-many. Many-to-many needs a junction table.
4. **Choose keys.** Give every table a primary key and add foreign keys where tables connect.
5. **Create and fill the tables.** Insert a few rows of sample data, including edge cases (no orders, duplicate names, NULL values).
6. **Write the queries.** Answer the questions the situation asks, using `JOIN`, `GROUP BY`, `HAVING`, subqueries and so on.
7. **Check the result.** Does the output match what you expected by hand? If not, find out why.

## File template

Each problem file follows this order so it can be run again and again:

```sql
-- Problem: <short title>
-- Situation: <describe the scenario in 2-3 lines>
-- Tasks:
--   1. <question to answer>
--   2. <question to answer>

USE Practice;

-- Reset (drop child tables first, then parents)
DROP TABLE IF EXISTS child_table;
DROP TABLE IF EXISTS parent_table;

-- Create (parents first, then children)
CREATE TABLE parent_table (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL
);

-- Insert sample data
INSERT INTO parent_table (name) VALUES ('Example');

-- Task 1
SELECT * FROM parent_table;

-- Task 2
-- your query here
```

## Tips

- **Re-runnable files:** keep the `DROP TABLE IF EXISTS` lines at the top so the file never fails with "table already exists" or duplicates rows.
- **Order matters:** drop children before parents, create parents before children.
- **Separate setup from queries:** for bigger problems, put tables and data in a `setup` file and keep queries in another.
- **Comment your reasoning:** write why you chose a table or a key, not just what the code does.
- **Do not commit passwords.** Keep `"askForPassword": true` in the connection settings, or add `.vscode/` to `.gitignore`.

## Common errors

| Error | Likely cause |
|---|---|
| `Table already exists` | Missing `DROP TABLE IF EXISTS` at the top |
| `Cannot add or update a child row` | Inserting into a child table before its parent row exists |
| `Cannot delete or update a parent row` | Dropping or deleting a parent while children still reference it |
| `Unknown database` | Run `CREATE DATABASE Practice;` first |
| `Access denied for user 'bisu'` | Password mismatch, reset it with `ALTER USER` in `sudo mariadb` |

## Progress

| File | Problem | Status |
|---|---|---|
| sql1.sql |  |  |
| sql2.sql |  |  |
| sql3.sql |  |  |