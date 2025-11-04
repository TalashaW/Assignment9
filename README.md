# FastAPI Calculator with PostgreSQL Database Integration

A comprehensive FastAPI application integrated with PostgreSQL database, demonstrating CRUD operations, relational database design, and Docker Compose orchestration with pgAdmin for database management.

---

# Overview

This project demonstrates modern full-stack development practices by implementing a calculator application with complete database integration. It includes PostgreSQL database setup, table relationships with foreign keys, CRUD operations, pgAdmin interface, and Docker containerization for consistent deployment.

---

# 🧩 1. Install Homebrew (Mac Only)

> Skip this step if you're on Windows.

Homebrew is a package manager for macOS.  
You'll use it to easily install Git, Python, Docker, etc.

**Install Homebrew:**

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

**Verify Homebrew:**

```bash
brew --version
```

If you see a version number, you're good to go.

---

# 🧩 2. Install and Configure Git

## Install Git

- **MacOS (using Homebrew)**

```bash
brew install git
```

- **Windows**

Download and install [Git for Windows](https://git-scm.com/download/win).  
Accept the default options during installation.

**Verify Git:**

```bash
git --version
```

---

## Configure Git Globals

Set your name and email so Git tracks your commits properly:

```bash
git config --global user.name "Your Name"
git config --global user.email "your_email@example.com"
```

Confirm the settings:

```bash
git config --list
```

---

## Generate SSH Keys and Connect to GitHub

> Only do this once per machine.

1. Generate a new SSH key:

```bash
ssh-keygen -t ed25519 -C "your_email@example.com"
```

(Press Enter at all prompts.)

2. Start the SSH agent:

```bash
eval "$(ssh-agent -s)"
```

3. Add the SSH private key to the agent:

```bash
ssh-add ~/.ssh/id_ed25519
```

4. Copy your SSH public key:

- **Mac/Linux:**

```bash
cat ~/.ssh/id_ed25519.pub | pbcopy
```

- **Windows (Git Bash):**

```bash
cat ~/.ssh/id_ed25519.pub | clip
```

5. Add the key to your GitHub account:
   - Go to [GitHub SSH Settings](https://github.com/settings/keys)
   - Click **New SSH Key**, paste the key, save.

6. Test the connection:

```bash
ssh -T git@github.com
```

You should see a success message.

---

# 🧩 3. Clone the Repository

Now you can safely clone the project:

```bash
git clone <your-repository-url>
cd <your-repository-name>
```

---

# 🛠️ 4. Install Docker Desktop

This project uses Docker Compose to run multiple services (FastAPI, PostgreSQL, pgAdmin) in containers.

## Install Docker Desktop

- **MacOS (Homebrew)**

```bash
brew install --cask docker
```

Then open Docker Desktop from Applications.

- **Windows**

Download and install [Docker Desktop for Windows](https://www.docker.com/products/docker-desktop/).  
✅ Make sure you enable **WSL 2** during setup if prompted.

**Verify Docker:**

```bash
docker --version
docker-compose --version
```

**Start Docker Desktop** and ensure it's running (check the system tray/menu bar).

---

# 🛠️ 5. Install Python 3.10+ (Optional)

> You don't strictly need Python installed locally since Docker runs it, but it's useful for development.

## Install Python

- **MacOS (Homebrew)**

```bash
brew install python
```

- **Windows**

Download and install [Python for Windows](https://www.python.org/downloads/).  
✅ Make sure you **check the box** `Add Python to PATH` during setup.

**Verify Python:**

```bash
python3 --version
```
or
```bash
python --version
```

---

### Install Required Packages (Optional - for local development)

```bash
pip install -r requirements.txt
```

**Dependencies:**
- fastapi==0.115.4 - Web framework
- uvicorn==0.32.0 - ASGI server
- pydantic==2.9.2 - Data validation
- jinja2==3.1.4 - Template engine
- psycopg2-binary==2.9.9 - PostgreSQL adapter
- sqlalchemy==2.0.23 - SQL toolkit

---

# 🚀 6. Running the Project with Docker

## Start All Services

```bash
docker-compose up --build
```

This will start three containers:
- **web** (FastAPI application) on port 8000
- **db** (PostgreSQL database) on port 5432
- **pgadmin** (Database management UI) on port 5050

**Wait for these messages:**
- ✅ `postgres_db | database system is ready to accept connections`
- ✅ `fastapi_calculator | Uvicorn running on http://0.0.0.0:8000`
- ✅ `pgadmin | Listening at: http://[::]:80`

---

## Access the Services

| Service | URL | Credentials |
|---------|-----|-------------|
| **FastAPI App** | http://localhost:8000 | N/A |
| **API Documentation** | http://localhost:8000/docs | N/A |
| **pgAdmin** | http://localhost:5050 | Email: `admin@example.com`<br>Password: `admin` |

---

# 🗄️ 7. Database Setup in pgAdmin

## Step 1: Login to pgAdmin

1. Open http://localhost:5050 in your browser
2. Login with:
   - **Email:** `admin@example.com`
   - **Password:** `admin`

## Step 2: Register PostgreSQL Server

1. Right-click **Servers** → **Register** → **Server**
2. **General Tab:**
   - Name: `FastAPI Calculator DB`
3. **Connection Tab:**
   - Host name/address: `db`
   - Port: `5432`
   - Maintenance database: `fastapi_db`
   - Username: `postgres`
   - Password: `postgres`
   - ☑️ Save password

4. Click **Save**

## Step 3: Open Query Tool

1. Expand: **Servers** → **FastAPI Calculator DB** → **Databases** → **fastapi_db**
2. Right-click **fastapi_db** → **Query Tool**

---

# 📊 8. Execute SQL Operations

All SQL scripts are located in the `sql_scripts/` directory. Execute them in order:

## A. Create Tables

**File:** `sql_scripts/01_create_tables.sql`

```sql
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE calculations (
    id SERIAL PRIMARY KEY,
    operation VARCHAR(20) NOT NULL,
    operand_a FLOAT NOT NULL,
    operand_b FLOAT NOT NULL,
    result FLOAT NOT NULL,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_id INTEGER NOT NULL,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);
```

**Expected Output:** `CREATE TABLE` (twice)

---

## B. Insert Data

**File:** `sql_scripts/02_insert_data.sql`

```sql
-- Insert Users
INSERT INTO users (username, email) 
VALUES 
('alice', 'alice@example.com'), 
('bob', 'bob@example.com');

-- Insert Calculations
INSERT INTO calculations (operation, operand_a, operand_b, result, user_id)
VALUES
('add', 2, 3, 5, 1),
('divide', 10, 2, 5, 1),
('multiply', 4, 5, 20, 2);
```

**Expected Output:** `INSERT 0 2` and `INSERT 0 3`

---

## C. Query Data

**File:** `sql_scripts/03_queries.sql`

```sql
-- Retrieve all users
SELECT * FROM users;

-- Retrieve all calculations
SELECT * FROM calculations;

-- Join users and calculations
SELECT u.username, c.operation, c.operand_a, c.operand_b, c.result
FROM calculations c
JOIN users u ON c.user_id = u.id;
```

**Expected Output:** 2 rows, 3 rows, and 3 rows respectively

---

## D. Update Data

**File:** `sql_scripts/04_update_data.sql`

```sql
-- Update a calculation result
UPDATE calculations
SET result = 6
WHERE id = 1;

-- Verify the update
SELECT * FROM calculations WHERE id = 1;
```

**Expected Output:** `UPDATE 1` and 1 row with result = 6

---

## E. Delete Data

**File:** `sql_scripts/05_delete_data.sql`

```sql
-- Delete a calculation
DELETE FROM calculations
WHERE id = 2;

-- Verify the deletion
SELECT * FROM calculations;
```

**Expected Output:** `DELETE 1` and 2 remaining rows

---

# 🎯 9. API Usage Examples

The FastAPI calculator provides REST endpoints for arithmetic operations.

## Using curl

```bash
# Addition
curl -X POST "http://localhost:8000/add" \
  -H "Content-Type: application/json" \
  -d '{"a": 10, "b": 5}'

# Subtraction
curl -X POST "http://localhost:8000/subtract" \
  -H "Content-Type: application/json" \
  -d '{"a": 10, "b": 5}'

# Multiplication
curl -X POST "http://localhost:8000/multiply" \
  -H "Content-Type: application/json" \
  -d '{"a": 10, "b": 5}'

# Division
curl -X POST "http://localhost:8000/divide" \
  -H "Content-Type: application/json" \
  -d '{"a": 10, "b": 5}'
```

## Expected Response

```json
{
  "result": 15
}
```

## Interactive API Documentation

Visit http://localhost:8000/docs to use the interactive Swagger UI where you can:
- Test all endpoints
- View request/response schemas
- See example values

---

# 🛑 10. Stopping the Application

## Stop All Containers

```bash
docker-compose down
```

## Stop and Remove Volumes (Fresh Start)

```bash
docker-compose down -v
```

**⚠️ Warning:** This will delete all database data!

---

# 📁 11. Project Structure

```
fastapi-calculator/
├── app/
│   └── operations.py          # Calculator operations
├── templates/
│   └── index.html             # Frontend interface
├── sql_scripts/               # SQL operation scripts
│   ├── 01_create_tables.sql
│   ├── 02_insert_data.sql
│   ├── 03_queries.sql
│   ├── 04_update_data.sql
│   └── 05_delete_data.sql
├── screenshots/               # Assignment documentation
├── documentation/             # Project documentation
├── logs/                      # Application logs
├── docker-compose.yml         # Service orchestration
├── Dockerfile                 # FastAPI container build
├── requirements.txt           # Python dependencies
├── main.py                    # Application entry point
└── README.md                  # This file
```

---

# 🔧 12. Troubleshooting

## Port Already in Use

**Problem:** Port 8000, 5432, or 5050 is already occupied

**Solution:**

```bash
# Check what's using the port (Windows)
netstat -ano | findstr :8000

# Check what's using the port (Mac/Linux)
lsof -i :8000

# Stop all Docker containers
docker-compose down

# Or modify ports in docker-compose.yml
```

---

## Cannot Connect to Database in pgAdmin

**Problem:** pgAdmin shows connection error

**Solutions:**
- ✅ Use hostname `db`, NOT `localhost` or `127.0.0.1`
- ✅ Verify credentials: `postgres` / `postgres`
- ✅ Wait 30-60 seconds after startup for database initialization
- ✅ Check containers are running: `docker ps`
- ✅ Check logs: `docker-compose logs db`

---

## Tables Already Exist Error

**Problem:** `ERROR: relation "users" already exists`

**Solution:**

```sql
-- Drop existing tables first
DROP TABLE IF EXISTS calculations CASCADE;
DROP TABLE IF EXISTS users CASCADE;

-- Then recreate them
```

---

## pgAdmin Connection Timeout

**Problem:** "Application has lost the database connection"

**Solution:** Click "OK" to reconnect. This is normal after idle periods. Your data is safe.

---

## Docker Build Fails

**Problem:** `docker-compose up --build` fails

**Solution:**

```bash
# Clean Docker cache
docker system prune -a

# Rebuild without cache
docker-compose build --no-cache

# Restart Docker Desktop
```

---

# 🔥 Useful Commands Cheat Sheet

| Action                         | Command                                          |
| ------------------------------- | ------------------------------------------------ |
| Install Homebrew (Mac)          | `/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"` |
| Install Git                     | `brew install git` or Git for Windows installer |
| Configure Git Global Username  | `git config --global user.name "Your Name"`      |
| Configure Git Global Email     | `git config --global user.email "you@example.com"` |
| Clone Repository                | `git clone <repo-url>`                          |
| Start Docker Services           | `docker-compose up --build`                      |
| Stop Docker Services            | `docker-compose down`                            |
| View Running Containers         | `docker ps`                                      |
| View Container Logs             | `docker-compose logs <service-name>`             |
| Access PostgreSQL CLI           | `docker exec -it postgres_db psql -U postgres -d fastapi_db` |
| Push Code to GitHub             | `git add . && git commit -m "message" && git push` |

---

# 📊 Database Schema

## Users Table

Stores user account information.

| Column | Type | Constraints | Description |
|--------|------|-------------|-------------|
| id | SERIAL | PRIMARY KEY | Auto-incrementing user ID |
| username | VARCHAR(50) | NOT NULL, UNIQUE | Unique username |
| email | VARCHAR(100) | NOT NULL, UNIQUE | Unique email address |
| created_at | TIMESTAMP | DEFAULT CURRENT_TIMESTAMP | Account creation time |

## Calculations Table

Stores calculation history with foreign key to users.

| Column | Type | Constraints | Description |
|--------|------|-------------|-------------|
| id | SERIAL | PRIMARY KEY | Auto-incrementing calculation ID |
| operation | VARCHAR(20) | NOT NULL | Operation type (add, subtract, etc.) |
| operand_a | FLOAT | NOT NULL | First number |
| operand_b | FLOAT | NOT NULL | Second number |
| result | FLOAT | NOT NULL | Calculation result |
| timestamp | TIMESTAMP | DEFAULT CURRENT_TIMESTAMP | When calculation was performed |
| user_id | INTEGER | NOT NULL, FOREIGN KEY | References users(id) ON DELETE CASCADE |

**Relationship:** One user → Many calculations (One-to-Many)

---


---

# 📎 Quick Links

- [FastAPI Documentation](https://fastapi.tiangolo.com/)
- [PostgreSQL Documentation](https://www.postgresql.org/docs/)
- [Docker Desktop](https://www.docker.com/products/docker-desktop/)
- [pgAdmin Documentation](https://www.pgadmin.org/docs/)
- [Git Downloads](https://git-scm.com/downloads)
- [Python Downloads](https://www.python.org/downloads/)
- [GitHub SSH Setup Guide](https://docs.github.com/en/authentication/connecting-to-github-with-ssh)
