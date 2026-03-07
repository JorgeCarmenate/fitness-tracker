const express = require('express');
const router = express.Router();
const pool = require('../db');

// GET all categories
router.get('/', async (req, res) => {
    try {
        const [rows] = await pool.query('SELECT * FROM CATEGORY ORDER BY category_name');
        res.json(rows);
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
});

// GET single category with its exercises
router.get('/:id', async (req, res) => {
    try {
        const [category] = await pool.query(
            'SELECT * FROM CATEGORY WHERE category_id = ?',
            [req.params.id]
        );
        if (category.length === 0) return res.status(404).json({ error: 'Category not found' });

        const [exercises] = await pool.query(
            'SELECT * FROM EXERCISE WHERE category_id = ? ORDER BY exercise_name',
            [req.params.id]
        );
        res.json({ ...category[0], exercises });
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
});

module.exports = router;
