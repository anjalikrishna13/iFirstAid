const express = require('express');
const router = express.Router();
const bcrypt = require('bcryptjs');
const jwt = require('jsonwebtoken');
const db = require('../database');

// Register Hospital
router.post('/register', async (req, res) => {
    try {
        const { name, address, contact_number, email, password, lat, lng } = req.body;

        db.get('SELECT * FROM hospitals WHERE hospital_id = ?', [email], async (err, row) => {
            if (err) return res.status(500).send('Database error');
            if (row) return res.status(400).json({ detail: 'Email already registered' });

            const salt = await bcrypt.genSalt(10);
            const password_hash = await bcrypt.hash(password, salt);

            db.run(
                'INSERT INTO hospitals (hospital_id, name, address, contact_number, password_hash, lat, lng) VALUES (?, ?, ?, ?, ?, ?, ?)',
                [email, name, address, contact_number, password_hash, lat, lng],
                function(err) {
                    if (err) return res.status(500).send('Database error');

                    const payload = { hospital: { id: email } };
                    jwt.sign(
                        payload,
                        process.env.JWT_SECRET || 'fallback_secret',
                        { expiresIn: '7d' },
                        (err, token) => {
                            if (err) throw err;
                            res.json({ token, hospital_id: email });
                        }
                    );
                }
            );
        });
    } catch (err) {
        console.error(err.message);
        res.status(500).send('Server error');
    }
});

// Login Hospital
router.post('/login', async (req, res) => {
    try {
        const { email, password } = req.body;

        db.get('SELECT * FROM hospitals WHERE hospital_id = ?', [email], async (err, hospital) => {
            if (err) return res.status(500).send('Database error');
            if (!hospital) {
                return res.status(401).json({ detail: 'Incorrect email or password' });
            }

            const isMatch = await bcrypt.compare(password, hospital.password_hash);
            if (!isMatch) {
                return res.status(401).json({ detail: 'Incorrect email or password' });
            }

            const payload = { hospital: { id: hospital.hospital_id } };
            jwt.sign(
                payload,
                process.env.JWT_SECRET || 'fallback_secret',
                { expiresIn: '7d' },
                (err, token) => {
                    if (err) throw err;
                    res.json({ token, hospital_id: hospital.hospital_id });
                }
            );
        });
    } catch (err) {
        console.error(err.message);
        res.status(500).send('Server error');
    }
});

module.exports = router;
