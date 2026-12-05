# E-Learning

An online learning tool for Rivers State University. It is a PHP/MySQL application with
separate admin, lecturer and student areas (courses, lessons, quizzes, scores).

## Requirements

- PHP 8.x (with `mysqli`)
- MySQL or MariaDB
- A web server (Apache with `mod_rewrite`, or PHP's built-in server)

## Setup (local)

1. **Create the database and import the schema**

   ```bash
   mariadb -u root -p -e "CREATE DATABASE IF NOT EXISTS elearnings CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;"
   mariadb -u root -p elearnings < db/elearnings.sql
   mariadb -u root -p elearnings < db/elearnings-fixes.sql
   ```

   `db/elearnings.sql` is the original dump. `db/elearnings-fixes.sql` adds the tables and
   columns that were missing from that dump (`company`, `feedbacks`, `logs`, `scores`,
   `courses.level`, `students.level`).

2. **Configure database credentials**

   The app reads credentials from `required/sql.php`. Defaults:

   - host: `127.0.0.1`
   - port: `3307`
   - user: `elearnings`
   - password: `elearnings123`
   - database: `elearnings`

   Override any of them with the environment variables `DB_HOST`, `DB_PORT`,
   `DB_USER`, `DB_PASS` and `DB_NAME`.

   To create the default local user:

   ```sql
   CREATE USER IF NOT EXISTS 'elearnings'@'localhost' IDENTIFIED BY 'elearnings123';
   CREATE USER IF NOT EXISTS 'elearnings'@'127.0.0.1' IDENTIFIED BY 'elearnings123';
   GRANT ALL PRIVILEGES ON elearnings.* TO 'elearnings'@'localhost';
   GRANT ALL PRIVILEGES ON elearnings.* TO 'elearnings'@'127.0.0.1';
   FLUSH PRIVILEGES;
   ```

   If you are using the system MariaDB/MySQL service on the default port instead of the
   project-local instance below, run the server with `DB_PORT=3306`.

3. **Run the app**

   Using PHP's built-in server (from the project root):

   ```bash
   php -S 127.0.0.1:8000 router.php
   ```

   Then open <http://127.0.0.1:8000>.

   > `router.php` emulates the `.htaccess` extensionless-URL rewrite for the built-in
   > server. If you use Apache, enable `mod_rewrite` and point the document root at this
   > folder instead.

### Project-local MariaDB instance

This checkout has a self-contained MariaDB data directory in `.local/mysql` (ignored by
git) that runs on port `3307`, so it can coexist with a system database on `3306`.

Start it with:

```bash
nohup mariadbd --no-defaults \
  --datadir="$PWD/.local/mysql/data" \
  --socket="$PWD/.local/mysql/run/mysqld.sock" \
  --port=3307 --bind-address=127.0.0.1 \
  --pid-file="$PWD/.local/mysql/run/mysqld.pid" \
  --log-error="$PWD/.local/mysql/run/mysqld.log" >/dev/null 2>&1 &
```

Check it with:

```bash
mysqladmin --socket="$PWD/.local/mysql/run/mysqld.sock" -uroot ping
```

Stop it with:

```bash
mysqladmin --socket="$PWD/.local/mysql/run/mysqld.sock" -uroot shutdown
```

## Demo accounts

The seeded accounts all use the password **`password123`**:

| Role     | Email                 |
| -------- | --------------------- |
| Admin    | `admin@gmail.com`     |
| Student  | `student@gmail.com`   |
| Lecturer | `teacher@gmail.com`   |
| Lecturer | `lecturer@gmail.com`  |
| Lecturer | `Prosper@gmail.com`   |

If you import the original dump on a fresh machine, reset them with:

```bash
php -r '$h=password_hash("password123", PASSWORD_BCRYPT); $c=mysqli_connect("127.0.0.1","elearnings","elearnings123","elearnings",3307); mysqli_query($c,"UPDATE users SET password=\"$h\""); echo "ok\n";'
```
