# Strapi Plugin Test CMS

Strapi 5 test projesi — [Image Optimizer](https://www.npmjs.com/package/@frkntmbs/strapi-plugin-image-optimizer) ve [Video Optimizer](https://www.npmjs.com/package/@frkntmbs/strapi-plugin-video-optimizer) pluginleriyle.

## Yerel geliştirme

```bash
cp .env.example .env
# .env içindeki secret değerlerini güncelle

npm install
npm run develop
```

Admin panel: http://localhost:1337/admin

## Production (Coolify)

### 1. GitHub

Repoyu GitHub'a push edin. `.env` dosyası git'e dahil edilmez.

### 2. Coolify — PostgreSQL

Coolify'da bir PostgreSQL veritabanı servisi oluşturun ve bağlantı bilgilerini not alın.

### 3. Coolify — Strapi uygulaması

| Ayar | Değer |
|------|-------|
| Build Pack | **Dockerfile** |
| Port | `1337` |
| Persistent Storage | `/opt/app/public/uploads` (medya dosyaları) |

### 4. Ortam değişkenleri

`.env.example` dosyasındaki tüm değişkenleri Coolify ortam değişkenlerine ekleyin:

- `APP_KEYS` — en az 2 adet, virgülle ayrılmış rastgele string
- `ADMIN_JWT_SECRET`, `API_TOKEN_SALT`, `TRANSFER_TOKEN_SALT`, `JWT_SECRET`, `ENCRYPTION_KEY`
- `DATABASE_CLIENT=postgres`
- `DATABASE_HOST`, `DATABASE_PORT`, `DATABASE_NAME`, `DATABASE_USERNAME`, `DATABASE_PASSWORD` (Coolify PostgreSQL servisinden)
- `URL=https://strtest.tombas.dev`
- `IS_PROXIED=true` (Coolify reverse proxy kullanıyorsa)

### 5. İlk deploy

Deploy sonrası admin kullanıcısı oluşturmak için Coolify terminalinden:

```bash
npm run strapi admin:create-user
```

## Docker Compose (yerel production testi)

```bash
cp .env.example .env
# DATABASE_CLIENT=postgres ve secret değerlerini ayarla

docker compose up --build
```

## Pluginler

- **Settings → Global → Image Optimizer** — görsel optimizasyon varsayılanları
- **Settings → Global → Video Optimizer** — video encoding varsayılanları (FFmpeg gerekli; Docker imajında kurulu)
