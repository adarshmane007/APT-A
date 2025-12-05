const express = require('express');
const app = express();

app.get('/', (_req, res) => res.send('Hello from private EC2 behind ALB'));
app.get('/health', (_req, res) => res.send('ok'));

const port = process.env.PORT || 8080;
app.listen(port, () => console.log(`API listening on ${port}`));
