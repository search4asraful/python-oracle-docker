# 🐍 Python + Oracle Database (Dockerized)

[![Python](https://img.shields.io/badge/Python-3.11-blue.svg)](https://www.python.org/)
[![Oracle XE](https://img.shields.io/badge/Oracle-21c%20XE-red.svg)](https://hub.docker.com/r/gvenzl/oracle-xe)
[![Docker](https://img.shields.io/badge/Docker-Compose-green.svg)](https://docs.docker.com/compose/)

This project demonstrates how to connect **Python** with an **Oracle Database** using `cx_Oracle` / `oracledb`, all running inside **Docker**. It includes an **interactive CLI menu** (`app.py`) with terminal clearing for CRUD operations on a `books` table.

---

## 📦 Features
- Fully containerized using **Docker Compose**
- Oracle Database XE 21c (via [gvenzl/oracle-xe](https://hub.docker.com/r/gvenzl/oracle-xe))
- Python with `cx_Oracle` / `oracledb` + Oracle Instant Client
- Interactive CLI for CRUD operations:
  - Insert books
  - Query books (shows "No books found" if empty)
  - Update book availability
  - Delete books
  - Exit
- Clears terminal after each input for better readability
- Live code updates using Docker volume mount (no rebuild required for `app.py` changes)

---

## 🚀 Getting Started

### 1️⃣ Clone this repo
```bash
git clone https://github.com/search4asraful/python-oracle-docker.git
cd python-oracle-docker
```

### 2️⃣ Build the images
```bash
docker compose build
```

### 3️⃣ Run the database (background)
```bash
docker compose up -d oracle-db
```

### 4️⃣ Run the Python script interactively
```bash
docker compose run --rm -it python-app
```
- `-it` allows interactive CLI input.
- The menu lets you insert, query, update, delete books dynamically.
- The screen is cleared after each input for a clean interface.

### 5️⃣ Stop everything
```bash
docker compose down
```

---

## 📂 Project Structure
```
python-oracle-docker/
├── Dockerfile           # Python app image (with Oracle Instant Client)
├── docker-compose.yml   # Defines Oracle DB + Python app services (with volume mount for live app.py)
└── app.py               # Interactive CLI for CRUD operations
```

---

## 📝 Sample Output

```
Choose operation:
1. Insert book
2. Query books
3. Update book availability
4. Delete book
5. Exit

Enter choice (1-5): 2

📖 No books found!

Enter choice (1-5): 1
Title: Oracle with Python
Author: Shahin Shaukat
Available (Y/N): Y
✅ Book inserted!

Enter choice (1-5): 2
📖 Books in database:
(1, 'Oracle with Python', 'Shahin Shaukat', 'Y')
```

---

## ⚠️ Notes
- Default Oracle DB password is set to `oracle` (see `docker-compose.yml`).
- Use Docker volume mount for `app.py` to update your code live without rebuilding.
- Tested with Docker Compose v2 (no `version:` key required).
- If querying an empty table, the CLI shows **“No books found!”**.

---

## 📜 License
MIT License — feel free to use and modify.
