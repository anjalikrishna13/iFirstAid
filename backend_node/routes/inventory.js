const express = require('express');
const router = express.Router();
const db = require('../database');
const auth = require('../middleware/auth');

// Get Inventory
router.get('/inventory/:hospital_id', (req, res) => {
    db.all('SELECT item_name, in_stock FROM inventory WHERE hospital_id = ?', [req.params.hospital_id], (err, rows) => {
        if (err) return res.status(500).send('Database error');
        res.json(rows.map(row => ({ item_name: row.item_name, in_stock: !!row.in_stock })));
    });
});

// Update Inventory - Protected
router.post('/inventory/:hospital_id', auth, (req, res) => {
    const { item_name, in_stock } = req.body;
    const hospital_id = req.params.hospital_id;

    if (req.hospital.id !== hospital_id) {
        return res.status(403).json({ detail: 'Unauthorized to update this inventory' });
    }

    db.run(
        'INSERT INTO inventory (hospital_id, item_name, in_stock) VALUES (?, ?, ?) ON CONFLICT(hospital_id, item_name) DO UPDATE SET in_stock = excluded.in_stock, updatedAt = CURRENT_TIMESTAMP',
        [hospital_id, item_name, in_stock ? 1 : 0],
        function(err) {
            if (err) return res.status(500).send('Database error');
            res.json({ message: 'Inventory updated successfully' });
        }
    );
});

// Delete Inventory Item - Protected
router.delete('/inventory/:hospital_id/:item_name', auth, (req, res) => {
    const { hospital_id, item_name } = req.params;

    if (req.hospital.id !== hospital_id) {
        return res.status(403).json({ detail: 'Unauthorized to delete this item' });
    }

    db.run(
        'DELETE FROM inventory WHERE hospital_id = ? AND item_name = ?',
        [hospital_id, item_name],
        function(err) {
            if (err) return res.status(500).send('Database error');
            if (this.changes === 0) return res.status(404).json({ detail: 'Item not found' });
            res.json({ message: 'Item deleted' });
        }
    );
});

// Haversine formula
function calculateDistance(lat1, lon1, lat2, lon2) {
    const R = 6371; // km
    const dLat = (lat2 - lat1) * Math.PI / 180;
    const dLon = (lon2 - lon1) * Math.PI / 180;
    const a = Math.sin(dLat / 2) * Math.sin(dLat / 2) +
        Math.cos(lat1 * Math.PI / 180) * Math.cos(lat2 * Math.PI / 180) *
        Math.sin(dLon / 2) * Math.sin(dLon / 2);
    const c = 2 * Math.atan2(Math.sqrt(a), Math.sqrt(1 - a));
    return R * c;
}

// Search Treatments/Hospitals
router.get('/search', (req, res) => {
    const { query, user_lat, user_lng } = req.query;
    if (!query || !user_lat || !user_lng) {
        return res.status(400).json({ detail: 'Missing parameters' });
    }

    const sql = `
        SELECT DISTINCT h.* 
        FROM hospitals h
        JOIN inventory i ON h.hospital_id = i.hospital_id
        WHERE i.item_name LIKE ? AND i.in_stock = 1
    `;

    db.all(sql, [`%${query}%`], (err, rows) => {
        if (err) {
            console.error(err);
            return res.status(500).send('Database error');
        }

        const results = rows.map(h => {
            const dist = calculateDistance(
                parseFloat(user_lat),
                parseFloat(user_lng),
                h.lat,
                h.lng
            );
            return {
                hospital_name: h.name,
                address: h.address,
                contact_number: h.contact_number,
                distance_km: Math.round(dist * 100) / 100
            };
        });

        results.sort((a, b) => a.distance_km - b.distance_km);
        res.json(results);
    });
});

module.exports = router;
