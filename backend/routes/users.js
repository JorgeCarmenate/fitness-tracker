const express = require('express');
const router = express.Router();
const pool = require('../db');

// GET all users
router.get('/', async (req, res) => {
    try {
        const [rows] = await pool.query('SELECT * FROM User ORDER BY name');
        res.json(rows);
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
});

// GET single user with their workouts
router.get('/:id', async (req, res) => {
    try {
        const [user] = await pool.query(
            'SELECT * FROM User WHERE user_id = ?',
            [req.params.id]
        );
        if (user.length === 0) return res.status(404).json({ error: 'User not found' });

        const [workouts] = await pool.query(
            'SELECT * FROM Workout WHERE user_id = ? ORDER BY workout_date DESC',
            [req.params.id]
        );
        res.json({ ...user[0], workouts });
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
});

module.exports = router;
