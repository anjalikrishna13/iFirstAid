const express = require('express');
const cors = require('cors');
const dotenv = require('dotenv');

// Load environment variables
dotenv.config();

const app = express();
const PORT = process.env.PORT || 5000;

// Middleware
app.use(cors());
app.use(express.json());

// Database Initialization
require('./database');

// Basic Routes
app.get('/', (req, res) => {
    res.json({ status: 'Hospital API is running' });
});

// Import Routes
const authRoutes = require('./routes/auth');
const inventoryRoutes = require('./routes/inventory');
app.use('/api', authRoutes);
app.use('/api', inventoryRoutes);

// Global Error Handler
app.use((err, req, res, next) => {
    console.error(err.stack);
    res.status(500).json({ detail: 'Something went wrong on the server' });
});

app.listen(PORT, () => {
    console.log(`Server is running on port ${PORT}`);
});
