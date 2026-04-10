-- ============================================================
-- Fitness Tracker App - Database Setup Script
-- Jorge Carmenate | PID: 6286973
-- Component Focus: EXERCISE Entity
-- ============================================================

DROP DATABASE IF EXISTS fitness_tracker;

-- Create and use the database
CREATE DATABASE IF NOT EXISTS fitness_tracker;
USE fitness_tracker;

-- ============================================================
-- TABLE: User
-- ============================================================
CREATE TABLE User (
    user_id   INT          PRIMARY KEY AUTO_INCREMENT,
    name      VARCHAR(100) NOT NULL,
    email     VARCHAR(100) UNIQUE NOT NULL,
    age       INT,
    weight    DECIMAL(5,2)
);

-- ============================================================
-- TABLE: CATEGORY
-- (Supports EXERCISE - each exercise belongs to one category)
-- ============================================================
CREATE TABLE CATEGORY (
    category_id   INT          PRIMARY KEY,
    category_name VARCHAR(50)  NOT NULL,
    description   TEXT
);

-- ============================================================
-- TABLE: Workout
-- (Each workout belongs to one user)
-- ============================================================
CREATE TABLE Workout (
    workout_id       INT          PRIMARY KEY AUTO_INCREMENT,
    workout_date     DATE         NOT NULL,
    duration_minutes INT CHECK (duration_minutes > 0),
    workout_type     VARCHAR(50),
    user_id          INT          NOT NULL,
    FOREIGN KEY (user_id) REFERENCES User(user_id)
);

-- ============================================================
-- TABLE: EXERCISE  (Jorge's assigned entity)
-- (Each exercise belongs to one category — many-to-one)
-- ============================================================
CREATE TABLE EXERCISE (
    exercise_id      INT          PRIMARY KEY,
    category_id      INT          NOT NULL,
    exercise_name    VARCHAR(100) NOT NULL,
    muscle_group     VARCHAR(50),
    equipment_needed VARCHAR(100),
    FOREIGN KEY (category_id) REFERENCES CATEGORY(category_id)
);

-- ============================================================
-- TABLE: Session
-- (Each session belongs to one workout — many-to-one)
-- (Each session includes exercises — one-to-many)
-- ============================================================
CREATE TABLE Session (
    session_id   INT   PRIMARY KEY,
    workout_id   INT   NOT NULL,
    session_date DATE  NOT NULL,
    start_time   TIME,
    end_time     TIME,
    notes        TEXT,
    FOREIGN KEY (workout_id) REFERENCES Workout(workout_id)
);

-- ============================================================
-- SAMPLE DATA
-- ============================================================

-- Users
INSERT INTO User (user_id, name, email, age, weight) VALUES
(1, 'Jorge Carmenate', 'jcarm@fiu.edu',   22, 175),
(2, 'Maria Lopez',     'mlopez@fiu.edu',  21, 135),
(3, 'David Chen',      'dchen@fiu.edu',   23, 190);

-- Categories
INSERT INTO CATEGORY (category_id, category_name, description) VALUES
(1, 'Strength',    'Resistance-based exercises targeting muscle growth and power'),
(2, 'Cardio',      'Aerobic exercises that improve cardiovascular endurance'),
(3, 'Flexibility', 'Stretching and mobility exercises for range of motion'),
(4, 'HIIT',        'High-Intensity Interval Training combining bursts of effort with rest');

-- Exercises (Jorge's component — 12 sample exercises across categories)
INSERT INTO EXERCISE (exercise_id, category_id, exercise_name, muscle_group, equipment_needed) VALUES
(1,  1, 'Barbell Bench Press',   'Chest',         'Barbell, Bench'),
(2,  1, 'Deadlift',              'Back / Legs',   'Barbell'),
(3,  1, 'Squat',                 'Legs',          'Barbell, Squat Rack'),
(4,  1, 'Overhead Press',        'Shoulders',     'Barbell'),
(5,  1, 'Dumbbell Curl',         'Biceps',        'Dumbbells'),
(6,  2, 'Treadmill Run',         'Legs / Cardio', 'Treadmill'),
(7,  2, 'Jump Rope',             'Full Body',     'Jump Rope'),
(8,  2, 'Cycling',               'Legs / Cardio', 'Stationary Bike'),
(9,  3, 'Hamstring Stretch',     'Legs',          'None'),
(10, 3, 'Yoga Flow',             'Full Body',     'Yoga Mat'),
(11, 4, 'Burpees',               'Full Body',     'None'),
(12, 4, 'Mountain Climbers',     'Core / Cardio', 'None');

-- Workouts
INSERT INTO Workout (workout_id, workout_date, duration_minutes, workout_type, user_id) VALUES
(1, '2025-03-01', 60, 'Strength',    1),
(2, '2025-03-02', 45, 'Cardio',      1),
(3, '2025-03-01', 30, 'Flexibility', 2),
(4, '2025-03-03', 50, 'HIIT',        3);

-- Sessions
INSERT INTO Session (session_id, workout_id, session_date, start_time, end_time, notes) VALUES
(1, 1, '2025-03-01', '08:00:00', '09:00:00', 'Focused on compound lifts'),
(2, 1, '2025-03-01', '09:05:00', '09:20:00', 'Cool-down stretches'),
(3, 2, '2025-03-02', '07:00:00', '07:45:00', '30 min run + jump rope intervals'),
(4, 3, '2025-03-01', '18:00:00', '18:30:00', 'Evening yoga session'),
(5, 4, '2025-03-03', '06:30:00', '07:20:00', 'Morning HIIT circuit');

-- ============================================================
-- VERIFICATION QUERIES
-- ============================================================

-- Show all exercises with their category
SELECT e.exercise_id, e.exercise_name, c.category_name,
       e.muscle_group, e.equipment_needed
FROM   EXERCISE e
       INNER JOIN CATEGORY c ON e.category_id = c.category_id
ORDER BY c.category_name, e.exercise_name;

-- Show exercises that need no equipment
SELECT exercise_name, muscle_group
FROM   EXERCISE
WHERE  equipment_needed = 'None';

-- Count exercises per category
SELECT c.category_name, COUNT(*) AS exercise_count
FROM   EXERCISE e
       INNER JOIN CATEGORY c ON e.category_id = c.category_id
GROUP BY c.category_name;
