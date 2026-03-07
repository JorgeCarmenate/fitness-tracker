const express = require('express');
const router = express.Router();
const pool = require('../db');

// GET all sessions (with workout info)
router.get('/', async (req, res) => {
    try {
        const [rows] = await pool.query(
            `SELECT s.session_id, s.workout_id, s.session_date,
                    s.start_time, s.end_time, s.notes,
                    w.workout_type
             FROM Session s
             INNER JOIN Workout w ON s.workout_id = w.workout_id
             ORDER BY s.session_date DESC, s.start_time DESC`
        );
        res.json(rows);
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
});

// GET sessions for a specific workout
router.get('/workout/:workoutId', async (req, res) => {
    try {
        const [rows] = await pool.query(
            `SELECT * FROM Session WHERE workout_id = ? ORDER BY start_time`,
            [req.params.workoutId]
        );
        res.json(rows);
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
});

// POST create new session
router.post('/', async (req, res) => {
    try {
        const { session_id, workout_id, session_date, start_time, end_time, notes } = req.body;
        await pool.query(
            `INSERT INTO Session (session_id, workout_id, session_date, start_time, end_time, notes)
             VALUES (?, ?, ?, ?, ?, ?)`,
            [session_id, workout_id, session_date, start_time, end_time, notes]
        );
        res.status(201).json({ message: 'Session created', session_id });
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
});

module.exports = router;
