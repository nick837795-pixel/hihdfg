# 🚀 PRIME Auto Ad - Discord Marketing Automation Dashboard

A production-ready, billion-dollar full-stack web dashboard for Discord advertising automation with real-time analytics, Discord OAuth2, and WebSocket integration.

## ✨ Features

### 🎯 Core Functionality
- **Discord OAuth2 Authentication** - Secure login with Discord
- **Real-Time Dashboard** - Live stats with WebSocket updates
- **Bot Controls** - Start/stop broadcasts, configure messages, manage channels
- **License Key System** - Lifetime, monthly, and weekly subscriptions
- **Multiple Payment Methods** - LTC, BTC, SOL, PayPal, CashApp, Robux
- **Support Ticket System** - Integrated customer support

### 🎨 Design Excellence
- **Cyberpunk Luxury Theme** - Dark backgrounds with electric purple and neon cyan
- **Glassmorphism Effects** - Premium frosted glass aesthetics
- **Particle Animations** - Dynamic floating particles and glow effects
- **Responsive Design** - Optimized for desktop, tablet, and mobile
- **Premium Typography** - Orbitron and Rajdhani fonts for that high-tech feel

### 🔧 Technical Features
- **Next.js 15 (App Router)** - Latest React framework with server components
- **TypeScript** - Full type safety across the entire codebase
- **Tailwind CSS** - Utility-first styling with custom configurations
- **Prisma ORM** - Type-safe database operations
- **Socket.io** - Real-time bidirectional communication
- **NextAuth.js** - Secure authentication system

## 📋 Prerequisites

- Node.js 18+ and npm/yarn
- Discord Developer Application (for OAuth2)
- PostgreSQL or SQLite database
- Your Discord self-bot API endpoint

## 🛠️ Installation

### 1. Clone and Install Dependencies

```bash
# Navigate to project directory
cd prime-auto-ad

# Install dependencies
npm install
```

### 2. Configure Environment Variables

Create a `.env` file in the root directory:

```bash
cp .env.example .env
```

Edit `.env` with your credentials:

```env
# Discord OAuth2 Configuration
DISCORD_CLIENT_ID=your_discord_client_id_here
DISCORD_CLIENT_SECRET=your_discord_client_secret_here
NEXTAUTH_URL=http://localhost:3000
NEXTAUTH_SECRET=generate_with_openssl_rand_base64_32

# Discord Bot API (Your self-bot backend)
DISCORD_BOT_API_URL=http://localhost:3001
NEXT_PUBLIC_WS_URL=http://localhost:3001

# Database
DATABASE_URL="file:./dev.db"

# Optional: Discord Webhook for Support Tickets
DISCORD_WEBHOOK_URL=your_webhook_url_here
```

### 3. Set Up Discord OAuth2

1. Go to [Discord Developer Portal](https://discord.com/developers/applications)
2. Create a new application
3. Go to OAuth2 settings
4. Add redirect URL: `http://localhost:3000/api/auth/callback/discord`
5. Copy Client ID and Client Secret to `.env`

### 4. Initialize Database

```bash
# Generate Prisma client
npx prisma generate

# Run database migrations
npx prisma db push

# (Optional) Open Prisma Studio to view data
npx prisma studio
```

### 5. Generate NextAuth Secret

```bash
openssl rand -base64 32
```

Copy the output to `NEXTAUTH_SECRET` in `.env`

## 🚀 Running the Application

### Development Mode

You need to run TWO servers:

**Terminal 1 - Next.js Frontend:**
```bash
npm run dev
```

**Terminal 2 - WebSocket Server:**
```bash
node websocket-server.js
```

The application will be available at:
- Frontend: http://localhost:3000
- WebSocket: http://localhost:3001

### Production Mode

```bash
# Build the application
npm run build

# Start production server
npm start

# In another terminal, start WebSocket server
NODE_ENV=production node websocket-server.js
```

## 🔌 Integrating Your Discord Bot

The dashboard communicates with your Discord self-bot through:

1. **HTTP API** - For sending start/stop commands
2. **WebSocket** - For real-time status updates

### Example Bot Integration

Your Discord bot should expose these endpoints:

```javascript
// POST /api/bot/start
{
  "userId": "user_id",
  "message": "Your ad message",
  "channels": ["channel_id_1", "channel_id_2"],
  "interval": 240,
  "delay": 5
}

// POST /api/bot/stop
{
  "userId": "user_id"
}
```

And emit WebSocket events:

```javascript
// When ad is sent
socket.emit('ad-sent', { channel: 'channel_id', success: true })

// Stats updates
socket.emit('stats-update', {
  adsSentToday: 10,
  totalAdsSent: 1000,
  connectedChannels: 5
})
```

## 📁 Project Structure

```
prime-auto-ad/
├── src/
│   ├── app/                    # Next.js App Router pages
│   │   ├── api/               # API routes
│   │   │   ├── auth/         # NextAuth endpoints
│   │   │   ├── bot/          # Bot control API
│   │   │   ├── keys/         # License key management
│   │   │   └── support/      # Support tickets
│   │   ├── dashboard/        # Main dashboard page
│   │   ├── layout.tsx        # Root layout
│   │   ├── page.tsx          # Landing page
│   │   └── globals.css       # Global styles
│   └── lib/
│       ├── auth.ts           # NextAuth configuration
│       ├── prisma.ts         # Prisma client
│       └── websocket.ts      # WebSocket client hook
├── prisma/
│   └── schema.prisma         # Database schema
├── websocket-server.js       # WebSocket server
├── package.json
├── tsconfig.json
├── tailwind.config.js
└── next.config.js
```

## 🎨 Customization

### Colors

Edit `tailwind.config.js` to change the color scheme:

```javascript
colors: {
  prime: {
    purple: '#8A2BE2',  // Main purple
    cyan: '#00F0FF',     // Accent cyan
    dark: '#050505',     // Background
  },
}
```

### Fonts

Modify `src/app/layout.tsx` to change fonts:

```typescript
import { YourFont } from 'next/font/google'
```

## 🔐 Security Considerations

1. **Never expose your bot token** - Keep it server-side only
2. **Use HTTPS in production** - Secure your WebSocket connections
3. **Validate all user input** - Prevent injection attacks
4. **Rate limit API endpoints** - Prevent abuse
5. **Secure your Discord OAuth2** - Use proper redirect URLs

## 📊 Database Management

### View Database

```bash
npx prisma studio
```

### Create Admin Key Manually

```bash
npx prisma db seed
```

Or use Prisma Studio to create keys directly.

### Backup Database

```bash
# SQLite
cp prisma/dev.db prisma/backup.db

# PostgreSQL
pg_dump dbname > backup.sql
```

## 🚢 Deployment

### Deploy to Vercel

1. Push code to GitHub
2. Import project in Vercel
3. Add environment variables
4. Deploy!

**Note:** You'll need to deploy the WebSocket server separately (Railway, Heroku, DigitalOcean, etc.)

### Deploy WebSocket Server

**Railway:**
```bash
railway up
```

**Heroku:**
```bash
heroku create
git push heroku main
```

## 🐛 Troubleshooting

### "Module not found" errors
```bash
rm -rf node_modules package-lock.json
npm install
```

### Database connection issues
```bash
npx prisma generate
npx prisma db push
```

### WebSocket not connecting
- Check if WebSocket server is running on port 3001
- Verify `NEXT_PUBLIC_WS_URL` in `.env`
- Check firewall settings

### Discord OAuth not working
- Verify redirect URLs in Discord Developer Portal
- Check `NEXTAUTH_URL` matches your domain
- Ensure Client ID and Secret are correct

## 📈 Performance Optimization

### Production Checklist

- ✅ Enable Prisma connection pooling
- ✅ Use Redis for session storage
- ✅ Enable Next.js image optimization
- ✅ Implement rate limiting
- ✅ Add database indexes
- ✅ Use CDN for static assets
- ✅ Enable Gzip compression
- ✅ Set up monitoring (Sentry, LogRocket)

## 📝 License

This project is proprietary software for PRIME Auto Ad.

## 🤝 Support

For support, create a ticket through the dashboard or join our Discord server.

## 🎉 Credits

Built with:
- Next.js 15
- React 19
- Tailwind CSS
- Prisma
- Socket.io
- NextAuth.js

---

**Made with 💜 by the PRIME Auto Ad Team**
