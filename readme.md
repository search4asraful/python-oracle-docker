# 🐍 Python + Oracle Database (Dockerized)

[![Python](https://img.shields.io/badge/Python-3.11-blue.svg)](https://www.python.org/)
[![Oracle XE](https://img.shields.io/badge/Oracle-21c%20XE-red.svg)](https://hub.docker.com/r/gvenzl/oracle-xe)
[![Docker](https://img.shields.io/badge/Docker-Compose-green.svg)](https://docs.docker.com/compose/)

This project demonstrates how to connect **Python** with an **Oracle Database** using `cx_Oracle` (or `oracledb`), all running inside **Docker**. It includes a simple script (`app.py`) that performs CRUD operations (Create, Read, Update, Delete) on a `books` table.

---

## 📦 Features
- Fully containerized using **Docker Compose**
- Oracle Database XE 21c (via [gvenzl/oracle-xe](https://hub.docker.com/r/gvenzl/oracle-xe))
- Python with `cx_Oracle` / `oracledb` + Oracle Instant Client
- Sample CRUD operations:
  - Create table
  - Insert data
  - Query data
  - Update data
  - Delete data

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

### 4️⃣ Run the Python script
```bash
docker compose run --rm python-app
```

### 5️⃣ Stop everything
```bash
docker compose down
```

---

## 📂 Project Structure
```
python-oracle-docker/
├── Dockerfile           # Python app image (with Oracle Instant Client)
├── docker-compose.yml   # Defines Oracle DB + Python app services
└── app.py               # Python CRUD operations example
```

---

## 📝 Sample Output
When you run the Python app, you should see output like:

```
📖 Query result after insert:
(1, 'Oracle with Python', 'Shahin Shaukat', 'Y')

📖 Query result after update:
(1, 'Oracle with Python', 'Shahin Shaukat', 'N')

📖 Query result after delete:

✅ Finished all operations!
```

---

## ⚠️ Notes
- Default Oracle DB password is set to `password` (see `docker-compose.yml`).
- If you want persistence across runs, mount a Docker volume for Oracle data.
- Tested with Docker Compose v2 (no need for `version:` key in `docker-compose.yml`).

---

## 📜 License
MIT License — feel free to use and modify.

