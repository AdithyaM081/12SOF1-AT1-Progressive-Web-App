const express = require('express');
const path = require('path');
const playersRouter = require('./routes/players');

const app = express();
const port = process.env.PORT || 3000;
const publicDirectory = path.join(__dirname, 'public');

app.use(express.static(publicDirectory));
app.use('/api', playersRouter);

app.get('/api/health', (request, response) => {
    response.json({ status: 'ok' });
});

app.listen(port, () => {
    console.log(`FootyDex is running at http://localhost:${port}`);
});
