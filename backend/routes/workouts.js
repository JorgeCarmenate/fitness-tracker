const express = require('express');
const router = express.Router();
const pool = require('../db');

// GET all workouts (with user name)
router.get('/', async (req, res) => {
    try {
        const [rows] = await pool.query(
            `SELECT w.workout_id, w.workout_date, w.duration_minutes,
                    w.workout_type, w.user_id, u.name AS user_name
             FROM Workout w
             INNER JOIN User u ON w.user_id = u.user_id
             ORDER BY w.workout_date DESC`
        );
        res.json(rows);
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
});

// GET workouts for a specific user
router.get('/user/:userId', async (req, res) => {
    try {
        const [rows] = await pool.query(
            `SELECT w.workout_id, w.workout_date, w.duration_minutes,
                    w.workout_type, w.user_id
             FROM Workout w
             WHERE w.user_id = ?
             ORDER BY w.workout_date DESC`,
            [req.params.userId]
        );
        res.json(rows);
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
});

// POST create new workout
router.post('/', async (req, res) => {
    try {
        const { workout_id, workout_date, duration_minutes, workout_type, user_id } = req.body;
        await pool.query(
            `INSERT INTO Workout (workout_id, workout_date, duration_minutes, workout_type, user_id)
             VALUES (?, ?, ?, ?, ?)`,
            [workout_id, workout_date, duration_minutes, workout_type, user_id]
        );
        res.status(201).json({ message: 'Workout created', workout_id });
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
});

module.exports = router;
