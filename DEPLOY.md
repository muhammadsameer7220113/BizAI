# Deploy BizAI

One Node process serves the API **and** the built web app.

## 1. Your own computer / VPS

Needs Node 18+ and build tools (`python3`, `make`, `g++`) for SQLite.

```bash
unzip BizAI-v1.0.zip
cd bizai
chmod +x start.sh
./start.sh
```

Open http://localhost:8080

Demo login: `malik@bizai.pk` / `Malik@123`

Before public use, edit `backend/.env`:

```
JWT_SECRET=a-long-random-string
NODE_ENV=production
SEED_DEMO=true
```

## 2. Docker (recommended)

```bash
cd bizai
docker compose up -d --build
```

App: http://localhost:8080  
Data is stored in the `bizai-data` volume.

## 3. Railway / Render / Fly

1. Push this folder to GitHub.
2. New Web Service, root = repo.
3. Build command:

```bash
cd web && npm ci && npm run build && cd ../backend && npm ci
```

4. Start command:

```bash
cd backend && node src/server.js
```

5. Set env vars from `backend/.env.example`.
6. Persistent disk on `backend/data` so the shop database survives restarts.

## 4. Nginx in front (optional)

```nginx
server {
  listen 80;
  server_name your-domain.com;
  location / {
    proxy_pass http://127.0.0.1:8080;
    proxy_set_header Host $host;
    proxy_set_header X-Forwarded-Proto $scheme;
    proxy_set_header X-Access-Token $http_x_access_token;
    proxy_set_header Authorization $http_authorization;
  }
}
```

Do **not** strip `Authorization` or `X-Access-Token`.

## After deploy

- Sign in with the demo account, or create your own shop.
- Add a Gemini key in `.env` if you want Noor to polish wording. Without a key, answers still use real book numbers.
- Change the demo password in Settings if the shop is public.
