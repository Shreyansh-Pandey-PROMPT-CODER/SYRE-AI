# Project Setup & Deployment Guide

## ⚠️ SECURITY FIRST - Sensitive Information

Your project contains **API keys** that must be kept private. The files are already protected:
- `.env.local` is excluded from git (see `.gitignore`)
- Only `.env.local.example` will be uploaded

## Local Development Setup

### 1. Environment Variables

Copy the example file and add your real credentials:
```bash
cp .env.local.example .env.local
```

Then edit `.env.local` and fill in:
- `OPENROUTER_API_KEY` - Get from [OpenRouter Dashboard](https://openrouter.ai)
- `GROQ_API_KEY` - Get from [Groq Console](https://groq.com)
- `DISCORD_WEBHOOK_URL` - Create in your Discord Server Settings → Integrations → Webhooks
- `NEXT_PUBLIC_SUPABASE_URL` & `NEXT_PUBLIC_SUPABASE_ANON_KEY` - Get from [Supabase Project](https://supabase.com)

⚠️ **NEVER commit `.env.local` to git!**

### 2. Install Dependencies

```bash
npm install
```

### 3. Run Development Server

```bash
npm run dev
```

Open [http://localhost:3000](http://localhost:3000) to see the app.

## GitHub Upload

### Prerequisites
- Install [Git](https://git-scm.com/download/win) on Windows
- Create a [GitHub account](https://github.com)

### Steps

**Option 1: Using Script (Windows)**
```bash
setup-git.bat
```

**Option 2: Manual Commands**

1. Configure git (one-time setup):
   ```bash
   git config --global user.name "Your Name"
   git config --global user.email "your@email.com"
   ```

2. Initialize repository:
   ```bash
   cd c:\Users\Shreyansh Pandey\Desktop\syre-ai
   git init
   git add .
   git commit -m "Initial commit: syre-ai project"
   ```

3. Create a new repository on [GitHub](https://github.com/new)

4. Connect and push:
   ```bash
   git branch -M main
   git remote add origin https://github.com/YOUR_USERNAME/syre-ai.git
   git push -u origin main
   ```

## Netlify Deployment

### 1. Connect GitHub to Netlify

1. Go to [netlify.com](https://netlify.com)
2. Click "Add new site" → "Import an existing project"
3. Select your GitHub account and the `syre-ai` repository

### 2. Build Settings

Set these in Netlify:
- **Build command:** `npm run build`
- **Publish directory:** `.next`
- **Node version:** 18+ (recommended)

### 3. Environment Variables (IMPORTANT!)

In Netlify Dashboard → Site Settings → Environment:

Add these variables with your **actual** API keys:
```
OPENROUTER_API_KEY=your_real_key_here
GROQ_API_KEY=your_real_key_here
DISCORD_WEBHOOK_URL=your_real_webhook_url
NEXT_PUBLIC_SUPABASE_URL=your_supabase_url
NEXT_PUBLIC_SUPABASE_ANON_KEY=your_supabase_key
```

### 4. Deploy

- Netlify will automatically deploy when you push to `main` branch
- Monitor build logs in Netlify Dashboard

## Security Checklist

- ✅ `.env.local` is in `.gitignore`
- ✅ `.env.local.example` shows required variables without secrets
- ✅ Environment variables set in Netlify (not in code)
- ✅ Sensitive files won't be exposed on GitHub

## Troubleshooting

**Issue: "git: command not found"**
- Install Git: https://git-scm.com/download/win
- Restart terminal after installation

**Issue: Netlify build fails**
- Check build logs in Netlify Dashboard
- Verify environment variables are set
- Ensure `.next` directory isn't in `.gitignore`

**Issue: "personal data exposed"**
- Never use real API keys in code - use environment variables only
- Check git history with: `git log --all --full-history -- .env.local`
- If exposed, regenerate all API keys immediately

## Need Help?

- [Next.js Docs](https://nextjs.org/docs)
- [Netlify Docs](https://docs.netlify.com)
- [GitHub Help](https://docs.github.com)
