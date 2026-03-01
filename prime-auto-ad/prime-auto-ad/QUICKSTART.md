# ⚡ Quick Start Guide - Get Running in 5 Minutes

## Prerequisites Checklist
- [ ] Node.js 18+ installed (`node --version`)
- [ ] npm or yarn installed
- [ ] Discord account
- [ ] Text editor (VS Code recommended)

## Step 1: Get Your Files Ready (30 seconds)

```bash
# Navigate to the project folder
cd prime-auto-ad

# Install everything
npm install
```

## Step 2: Set Up Discord OAuth (2 minutes)

### Create Discord Application
1. Go to https://discord.com/developers/applications
2. Click "New Application" → Name it "PRIME Auto Ad"
3. Go to "OAuth2" tab
4. Add redirect URL: `http://localhost:3000/api/auth/callback/discord`
5. Copy your **Client ID**
6. Click "Reset Secret" → Copy your **Client Secret**

### Generate Secret Key
```bash
# Run this command:
openssl rand -base64 32

# Copy the output
```

## Step 3: Configure Environment (1 minute)

```bash
# Copy example file
cp .env.example .env
```

Open `.env` and paste your values:
```env
DISCORD_CLIENT_ID=paste_your_client_id_here
DISCORD_CLIENT_SECRET=paste_your_client_secret_here
NEXTAUTH_SECRET=paste_the_openssl_output_here
NEXTAUTH_URL=http://localhost:3000

# Leave these as-is for local development
DISCORD_BOT_API_URL=http://localhost:3001
NEXT_PUBLIC_WS_URL=http://localhost:3001
DATABASE_URL="file:./dev.db"
```

## Step 4: Set Up Database (30 seconds)

```bash
# Generate Prisma client
npx prisma generate

# Create database
npx prisma db push
```

## Step 5: Launch! (30 seconds)

### Terminal 1 - Start Next.js
```bash
npm run dev
```

### Terminal 2 - Start WebSocket Server
```bash
node websocket-server.js
```

## Step 6: Open Your Dashboard

Go to: **http://localhost:3000**

Click the giant **"Login with Discord"** button and you're in! 🎉

---

## What You'll See

### Landing Page
- Stunning cyberpunk design
- Animated particles
- Big login button

### Dashboard (After Login)
- **Real-time stats**: Ads sent, channels, uptime
- **Broadcast controls**: Message input, channel manager
- **Live updates**: Everything updates without refreshing
- **Multiple tabs**: Dashboard, Keys, Payments, Support

---

## Common Issues & Fixes

### "Module not found" error
```bash
rm -rf node_modules package-lock.json
npm install
```

### Discord login not working
- Check `.env` file has correct Client ID and Secret
- Verify redirect URL in Discord matches exactly
- Make sure `NEXTAUTH_URL` is `http://localhost:3000`

### WebSocket not connecting
- Make sure WebSocket server is running (Terminal 2)
- Check port 3001 is not in use by another app
- Look for errors in Terminal 2

### Database error
```bash
npx prisma generate
npx prisma db push
```

---

## Next Steps

### Test the Broadcast System
1. Click "Dashboard" tab
2. Enter a message in "Ad Message"
3. Add a channel ID (any valid Discord channel)
4. Adjust interval (240s) and delay (5s)
5. Click "Start Broadcast"
6. Watch the stats update in real-time!

### Explore Other Features
- **Keys Tab**: Test key activation
- **Payments Tab**: View payment methods
- **Support Tab**: Create a test ticket

### Connect Your Discord Bot
See `example-bot-integration.js` for how to connect your actual Discord bot to send real messages.

---

## Pro Tips

### Use Multiple Terminals
Keep these running simultaneously:
- Terminal 1: `npm run dev` (Next.js)
- Terminal 2: `node websocket-server.js` (WebSocket)
- Terminal 3: `npx prisma studio` (Database viewer)

### View Database
```bash
npx prisma studio
```
Opens a GUI at http://localhost:5555 to see all your data

### Hot Reload
Changes to files automatically reload - no need to restart servers!

### Check Logs
- Next.js logs: Terminal 1
- WebSocket logs: Terminal 2
- Browser console: F12 in browser

---

## You're All Set! 🚀

Your billion-dollar dashboard is now running locally. Everything you see is production-ready code that can be deployed to the internet.

**Need help?** Check out:
- `README.md` - Full documentation
- `DEPLOYMENT.md` - How to deploy to production
- `FEATURES.md` - Complete feature list

**Ready to deploy?** Read `DEPLOYMENT.md` for step-by-step deployment to Vercel and Railway.

---

**Made with 💜 by the PRIME Auto Ad Team**
