require('dotenv').config();

const express = require('express');
const app = express();
const PORT = process.env.PORT || 3006;

const router       = require('./src/router/router');
const userRouter   = require('./src/router/userRouter');
const errorHandler = require('./src/middleware/errorHandler');

const allowedOrigins = [
    process.env.FRONTEND_URL,
    'http://localhost:3000',
    'http://127.0.0.1:3000',
    'http://localhost:3001',
    'http://127.0.0.1:3001'
].filter(Boolean);

app.use((req, res, next) => {
    const origin = req.headers.origin;

    if (!origin || allowedOrigins.includes(origin)) {
        res.setHeader('Access-Control-Allow-Origin', origin || '*');
    }

    res.setHeader('Vary', 'Origin');
    res.setHeader('Access-Control-Allow-Methods', 'GET,POST,PUT,DELETE,OPTIONS');
    res.setHeader('Access-Control-Allow-Headers', 'Content-Type, Authorization');

    if (req.method === 'OPTIONS') {
        return res.sendStatus(204);
    }

    next();
});

app.use(express.json());

app.get('/health', (req, res) => {
    res.status(200).json({ status: 'ok', message: 'Backend Dapur Malioboro aktif' });
});

app.use('/', router);
app.use('/user', userRouter);

app.use(errorHandler);

app.listen(PORT, () => {
    console.log(`Server berjalan di http://localhost:${PORT}`);
});
