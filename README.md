# 📡 VPS Monitor

Web dashboard untuk monitoring semua VPS dari satu halaman. Lihat status CPU, RAM, Disk, Uptime, dan online/offline tanpa perlu login ke masing-masing VPS.

```
VPS 1 (agent.sh) ──┐
VPS 2 (agent.sh) ──┼──► 1 Web Dashboard ◄── buka di browser
VPS 3 (agent.sh) ──┘
```

## Fitur

- Status **Online/Offline** otomatis
- CPU, RAM, Disk, Uptime per VPS
- Auto-refresh setiap 5 detik
- Dark theme, responsive
- Ringan (Node.js + Express)

## Setup

### 1. Server Monitor (jalankan di 1 VPS)

```bash
git clone https://github.com/iyann1255/monitorvps.git
cd monitorvps
npm install
node server.js
```

Dashboard: `http://IP-SERVER:3000`

### 2. Agent (jalankan di setiap VPS yang mau dimonitor)

Copy `agent.sh` ke tiap VPS, lalu:

```bash
chmod +x agent.sh
MONITOR_URL=http://IP-SERVER:3000 ./agent.sh &
```

### Environment Variables

| Variable | Default | Keterangan |
|----------|---------|------------|
| `PORT` | 3000 | Port server |
| `MONITOR_URL` | http://localhost:3000 | URL server monitor (untuk agent) |
| `INTERVAL` | 30 | Interval kirim data (detik) |

## API

| Method | Endpoint | Keterangan |
|--------|----------|------------|
| POST | `/api/report` | Agent kirim data VPS |
| GET | `/api/status` | Ambil status semua VPS |

## License

MIT
