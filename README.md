# Fitness Tracker App

**COP 4710 Final Project — Jorge Carmenate (PID: 6286973)**

Full-stack fitness tracking application with a React frontend and Node.js/Express backend connected to MySQL.

---

## Prerequisites

Make sure these are installed on your machine:

- **Node.js** (v18+) — [https://nodejs.org](https://nodejs.org)
- **MySQL** (8.0+) — already installed if you have MySQL Workbench
- **VS Code** — [https://code.visualstudio.com](https://code.visualstudio.com)

---

## Setup Instructions (VS Code)

### Step 1 — Open the project

Open VS Code, then **File → Open Folder** and select the `fitness-tracker` folder.

### Step 2 — Set up the database

Open **MySQL Workbench**, connect to your local server, then:

1. Click **File → Open SQL Script** and select `database/setup.sql`
2. Click the **lightning bolt ⚡** to execute the entire script
3. You should see the `fitness_tracker` database with 5 tables and sample data

**Or** from a terminal:
```
mysql -u root -p < database/setup.sql
```

### Step 3 — Configure the backend

Open a terminal in VS Code (**Ctrl + `**), then:

```bash
cd backend
```

Edit the `.env` file and replace `your_mysql_password_here` with your actual MySQL root password:

```
DB_HOST=localhost
DB_USER=root
DB_PASSWORD=YOUR_ACTUAL_PASSWORD
DB_NAME=fitness_tracker
PORT=5000
```

Then install dependencies and start the server:

```bash
npm install
npm run dev
```

You should see: **Server running on http://localhost:5000**

Test it by visiting http://localhost:5000/api/exercises in your browser — you should see JSON data.

### Step 4 — Start the frontend

Open a **second terminal** in VS Code (**Ctrl + Shift + `**), then:

```bash
cd frontend
npm install
npm run dev
```

You should see: **Local: http://localhost:3000**

Open http://localhost:3000 in your browser and the app is ready!

---

## Project Structure

```
fitness-tracker/
├── database/
│   └── setup.sql            # Full schema + sample data
├── backend/
│   ├── .env                 # DB credentials (edit this)
│   ├── db.js                # MySQL connection pool
│   ├── server.js            # Express server entry point
│   ├── package.json
│   └── routes/
│       ├── exercises.js     # CRUD for EXERCISE entity
│       ├── categories.js    # GET categories
│       ├── workouts.js      # GET/POST workouts
│       ├── sessions.js      # GET/POST sessions
│       └── users.js         # GET users
└── frontend/
    ├── index.html
    ├── vite.config.js       # Vite config + API proxy
    ├── package.json
    └── src/
        ├── main.jsx
        └── App.jsx          # Main React app
```

## API Endpoints

| Method | Endpoint                          | Description                        |
|--------|-----------------------------------|------------------------------------|
| GET    | /api/exercises                    | All exercises (joined w/ category) |
| GET    | /api/exercises/:id                | Single exercise                    |
| GET    | /api/exercises/category/:catId    | Exercises by category              |
| GET    | /api/exercises/muscle/:group      | Exercises by muscle group          |
| POST   | /api/exercises                    | Create new exercise                |
| PUT    | /api/exercises/:id                | Update exercise                    |
| DELETE | /api/exercises/:id                | Delete exercise                    |
| GET    | /api/categories                   | All categories                     |
| GET    | /api/categories/:id               | Category with its exercises        |
| GET    | /api/workouts                     | All workouts                       |
| GET    | /api/workouts/user/:userId        | Workouts for a user                |
| POST   | /api/workouts                     | Create new workout                 |
| GET    | /api/sessions                     | All sessions                       |
| POST   | /api/sessions                     | Create new session                 |
| GET    | /api/users                        | All users                          |
| GET    | /api/users/:id                    | User with their workouts           |
