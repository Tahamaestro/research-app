# Troubleshooting Guide

## If `run-all.bat` doesn't work:

### Option 1: Run PowerShell script instead
Right-click `START.ps1` → **"Run with PowerShell"**

### Option 2: Manual commands (Command Prompt)
```cmd
cd C:\Users\pc\Documents\Unreal Projects\theforgottenvillage\research-app

# 1. Start PostgreSQL (if Docker is installed)
docker run --name postgres -e POSTGRES_PASSWORD=postgres -e POSTGRES_DB=research_app -p 5432:5432 -d postgres

# 2. Generate Prisma client
npx prisma generate

# 3. Push database schema
npx prisma db push

# 4. Seed templates
npx tsx prisma/seed.ts

# 5. Start dev server
npm run dev
```

### Option 3: Manual commands (PowerShell)
```powershell
cd C:\Users\pc\Documents\Unreal Projects\theforgottenvillage\research-app

# 1. Start PostgreSQL
docker run --name postgres -e POSTGRES_PASSWORD=postgres -e POSTGRES_DB=research_app -p 5432:5432 -d postgres

# 2. Generate Prisma client
npx prisma generate

# 3. Push database schema
npx prisma db push

# 4. Seed templates
npx tsx prisma/seed.ts

# 5. Start dev server
npm run dev
```

---

## Common Issues

### "docker: command not found"
**Install Docker Desktop:** https://www.docker.com/products/docker-desktop/
Or install PostgreSQL directly: https://www.postgresql.org/download/windows/

### "Port 5432 already in use"
```cmd
# Stop existing container
docker stop postgres
docker rm postgres

# Or find what's using port 5432
netstat -ano | findstr :5432
taskkill /PID <PID> /F
```

### "Access is denied" / Permission errors
Run Command Prompt or PowerShell **as Administrator**

### "npx: command not found"
Install Node.js: https://nodejs.org/ (includes npm/npx)

### "Prisma Client not generated"
```cmd
npx prisma generate
```

### Database connection errors
Check `.env.local` has correct DATABASE_URL:
```
DATABASE_URL="postgresql://postgres:postgres@localhost:5432/research_app"
```

---

## Verify It's Working

1. Open http://localhost:3000
2. Click "Get Started" → Sign up
3. Go to Dashboard → Documents → "New Document"
4. Select a template (e.g., "IEEE Conference Paper")
5. Edit content, click "Save"
6. Click "Export" → Choose format (PDF, DOCX, PPTX, MD, HTML)

---

## Alternative: Use SQLite (No Docker/PostgreSQL needed)

Edit `prisma/schema.prisma`:
```prisma
datasource db {
  provider = "sqlite"
  url      = "file:./dev.db"
}
```

Then run:
```cmd
npx prisma generate
npx prisma db push
npx tsx prisma/seed.ts
npm run dev
```

---

## Still stuck?
Run this to see errors:
```cmd
npm run dev
```
Check the terminal output for specific error messages.