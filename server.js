const express = require('express');
const app = express();
const PORT = process.env.PORT || 3000;

app.use(express.json());
app.use(express.static('public'));

const vpsData = {};

// Agent kirim data ke sini
app.post('/api/report', (req, res) => {
  const { hostname, cpu, ram, disk, uptime, ip } = req.body;
  if (!hostname) return res.status(400).json({ error: 'hostname required' });
  vpsData[hostname] = { hostname, cpu, ram, disk, uptime, ip, lastSeen: Date.now() };
  res.json({ ok: true });
});

// Dashboard ambil data dari sini
app.get('/api/status', (req, res) => {
  const now = Date.now();
  const list = Object.values(vpsData).map(v => ({
    ...v,
    online: (now - v.lastSeen) < 60000 // offline jika >60 detik tidak lapor
  }));
  res.json(list);
});

app.listen(PORT, () => console.log(`VPS Monitor running on port ${PORT}`));
