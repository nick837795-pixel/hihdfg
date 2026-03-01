# 🚀 Deployment Guide

## Prerequisites
- GitHub account
- Vercel account (for frontend)
- Railway/Heroku account (for WebSocket server)
- PostgreSQL database (recommended for production)

## Step 1: Prepare Your Code

### Update Environment Variables for Production

Create `.env.production`:

```env
# Production Discord OAuth2
DISCORD_CLIENT_ID=your_production_client_id
DISCORD_CLIENT_SECRET=your_production_client_secret
NEXTAUTH_URL=https://your-domain.com
NEXTAUTH_SECRET=your_production_secret

# Production Bot API
DISCORD_BOT_API_URL=https://your-bot-api.railway.app
NEXT_PUBLIC_WS_URL=https://your-websocket.railway.app

# Production Database (PostgreSQL)
DATABASE_URL="postgresql://user:password@host:5432/primeautoad"

# Discord Webhook
DISCORD_WEBHOOK_URL=https://discord.com/api/webhooks/...
```

### Update Discord OAuth2 Redirect URLs

1. Go to Discord Developer Portal
2. OAuth2 → Redirects
3. Add: `https://your-domain.com/api/auth/callback/discord`

## Step 2: Deploy Frontend to Vercel

### Option A: Via Vercel Dashboard

1. Push code to GitHub
2. Go to [vercel.com](https://vercel.com)
3. Click "New Project"
4. Import your GitHub repository
5. Configure:
   - Framework Preset: Next.js
   - Build Command: `npm run build`
   - Output Directory: `.next`
6. Add environment variables from `.env.production`
7. Deploy!

### Option B: Via Vercel CLI

```bash
# Install Vercel CLI
npm i -g vercel

# Login
vercel login

# Deploy
vercel --prod
```

## Step 3: Deploy WebSocket Server to Railway

### Create railway.json

```json
{
  "build": {
    "builder": "NIXPACKS"
  },
  "deploy": {
    "startCommand": "node websocket-server.js"
  }
}
```

### Deploy Steps

1. Go to [railway.app](https://railway.app)
2. Create new project
3. Choose "Deploy from GitHub repo"
4. Select your repository
5. Add environment variables:
   ```
   DATABASE_URL=postgresql://...
   WS_PORT=3001
   NEXT_PUBLIC_APP_URL=https://your-domain.vercel.app
   ```
6. Railway will auto-deploy

### Get WebSocket URL

Railway will provide a URL like: `your-app.railway.app`

Update this in your Vercel environment variables:
```
NEXT_PUBLIC_WS_URL=https://your-app.railway.app
```

## Step 4: Set Up Production Database

### PostgreSQL (Recommended)

**Option A: Railway PostgreSQL**
1. In Railway dashboard, click "New"
2. Select "Database" → "PostgreSQL"
3. Copy connection string
4. Update `DATABASE_URL` in Vercel and Railway

**Option B: Supabase**
1. Create account at [supabase.com](https://supabase.com)
2. Create new project
3. Get connection string from Settings → Database
4. Update environment variables

### Run Migrations

```bash
# On your local machine with production DATABASE_URL
npx prisma db push --schema=./prisma/schema.prisma
```

Or use Vercel's deployment script:

```json
// package.json
{
  "scripts": {
    "postinstall": "prisma generate",
    "vercel-build": "prisma generate && prisma db push && next build"
  }
}
```

## Step 5: Configure Discord Bot

Deploy your Discord bot to a server that's always running:

### Option A: Railway
- Same process as WebSocket server
- Use `example-bot-integration.js` as template
- Add `BOT_TOKEN` environment variable

### Option B: DigitalOcean Droplet
```bash
# SSH into droplet
ssh root@your-droplet-ip

# Install Node.js
curl -fsSL https://deb.nodesource.com/setup_18.x | sudo -E bash -
sudo apt-get install -y nodejs

# Clone your bot repo
git clone your-bot-repo
cd your-bot

# Install dependencies
npm install

# Install PM2 for process management
npm install -g pm2

# Start bot
pm2 start bot.js --name "prime-bot"
pm2 startup
pm2 save
```

## Step 6: Set Up SSL/HTTPS

### Vercel (Automatic)
Vercel automatically provides SSL certificates.

### Railway (Automatic)
Railway also provides SSL for custom domains.

### Custom Domain Setup

**Vercel:**
1. Go to Project Settings → Domains
2. Add your custom domain
3. Update DNS records as instructed

**Railway:**
1. Go to Settings → Networking
2. Add custom domain
3. Update CNAME record

## Step 7: Configure Monitoring

### Sentry (Error Tracking)

```bash
npm install @sentry/nextjs
```

```javascript
// sentry.client.config.js
import * as Sentry from "@sentry/nextjs"

Sentry.init({
  dsn: process.env.NEXT_PUBLIC_SENTRY_DSN,
  tracesSampleRate: 1.0,
})
```

### Vercel Analytics

```bash
npm install @vercel/analytics
```

```typescript
// app/layout.tsx
import { Analytics } from '@vercel/analytics/react'

export default function RootLayout({ children }) {
  return (
    <html>
      <body>
        {children}
        <Analytics />
      </body>
    </html>
  )
}
```

## Step 8: Performance Optimization

### Enable Caching

```javascript
// next.config.js
module.exports = {
  headers: async () => [
    {
      source: '/:path*',
      headers: [
        {
          key: 'Cache-Control',
          value: 'public, max-age=31536000, immutable',
        },
      ],
    },
  ],
}
```

### Enable Compression

```bash
npm install compression
```

### Database Connection Pooling

```prisma
// prisma/schema.prisma
datasource db {
  provider = "postgresql"
  url      = env("DATABASE_URL")
  directUrl = env("DIRECT_URL")
}
```

## Step 9: Set Up Backups

### Database Backups

**Automated PostgreSQL Backups:**
```bash
# Create backup script
echo "pg_dump \$DATABASE_URL > backup-\$(date +%Y%m%d).sql" > backup.sh
chmod +x backup.sh

# Add to crontab (daily at 2 AM)
crontab -e
0 2 * * * /path/to/backup.sh
```

### Code Backups
- Use GitHub for version control
- Enable branch protection
- Set up automated testing

## Step 10: Security Hardening

### Rate Limiting

```bash
npm install express-rate-limit
```

```typescript
// middleware.ts
import rateLimit from 'express-rate-limit'

const limiter = rateLimit({
  windowMs: 15 * 60 * 1000, // 15 minutes
  max: 100, // limit each IP to 100 requests per windowMs
})

export default limiter
```

### Security Headers

```javascript
// next.config.js
module.exports = {
  headers: async () => [
    {
      source: '/:path*',
      headers: [
        {
          key: 'X-Frame-Options',
          value: 'DENY',
        },
        {
          key: 'X-Content-Type-Options',
          value: 'nosniff',
        },
        {
          key: 'Referrer-Policy',
          value: 'strict-origin-when-cross-origin',
        },
      ],
    },
  ],
}
```

## Post-Deployment Checklist

- [ ] Frontend deployed and accessible
- [ ] WebSocket server running
- [ ] Database connected and migrated
- [ ] Discord OAuth2 working
- [ ] Bot integration functional
- [ ] SSL certificates active
- [ ] Custom domain configured
- [ ] Monitoring set up
- [ ] Error tracking enabled
- [ ] Backups scheduled
- [ ] Rate limiting active
- [ ] Security headers configured

## Troubleshooting

### "Internal Server Error" on Vercel
- Check Vercel logs: `vercel logs`
- Verify environment variables are set
- Check database connection

### WebSocket Connection Failed
- Verify Railway is running
- Check CORS settings
- Verify `NEXT_PUBLIC_WS_URL` is correct

### Database Connection Issues
- Check connection string format
- Verify database is accessible
- Run migrations: `npx prisma db push`

## Support

If you encounter issues:
1. Check logs in Vercel and Railway dashboards
2. Review environment variables
3. Test locally first with production settings
4. Contact support via the dashboard

---

**Deployment Complete! 🎉**

Your PRIME Auto Ad dashboard is now live and ready for production use.
