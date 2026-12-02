# Research App - Document & Presentation Template Studio

A full-stack web application for creating research papers and slide presentations with rich-text editing and multi-format export.

## Quick Start (One Click)

**Option 1: Double-click `run-all.bat`** - Handles everything automatically:
- Starts PostgreSQL via Docker
- Generates Prisma client
- Pushes database schema
- Starts the dev server

**Option 2: Double-click `START.ps1`** (Right-click → "Run with PowerShell") - Same but with PowerShell

**Option 3: Manual commands**
```bash
# 1. Start PostgreSQL (if not running)
docker run --name postgres -e POSTGRES_PASSWORD=postgres -e POSTGRES_DB=research_app -p 5432:5432 -d postgres

# 2. Install dependencies (already done)
npm install

# 3. Generate Prisma client
npx prisma generate

# 4. Push database schema
npx prisma db push

# 5. Start dev server
npm run dev
```

Then open **http://localhost:3000** in your browser.

## Features

- **Rich Text Editor** (TipTap/ProseMirror) with WYSIWYG toolbar
- **Two Editor Modes**: Research Documents & Slide Presentations
- **Templates**: IEEE papers, APA thesis, literature reviews, slide decks
- **Export Formats**: PDF, DOCX, PPTX, Markdown, HTML
- **Authentication**: Email/password + OAuth (Google, GitHub)
- **Auto-save** with debounced persistence
- **Dark mode** support

## Tech Stack

- **Framework**: Next.js 14 (App Router) + React 19 + TypeScript
- **Styling**: Tailwind CSS + shadcn/ui (Radix UI)
- **Editor**: TipTap with custom extensions (citations, footnotes, math, slides)
- **Database**: PostgreSQL + Prisma ORM
- **Auth**: NextAuth.js
- **Exports**: Puppeteer (PDF), docx, pptxgenjs, turndown (Markdown)

## Project Structure

```
src/
├── app/
│   ├── (auth)/          # Sign in, sign up pages
│   ├── (dashboard)/     # Protected dashboard routes
│   │   ├── documents/   # Document list & editor
│   │   ├── templates/   # Template gallery
│   │   └── settings/    # User settings
│   └── api/             # API routes (documents, templates, exports, auth)
├── components/
│   ├── editor/          # TipTap editor component
│   ├── ui/              # shadcn/ui components
│   └── providers/       # Session provider
├── lib/
│   ├── tiptap/          # Editor extensions & config
│   ├── auth.ts          # NextAuth config
│   ├── prisma.ts        # Prisma client
│   └── utils.ts         # Utility functions
└── prisma/
    └── schema.prisma    # Database schema
```

## Development

```bash
# Run dev server
npm run dev

# Run linting
npm run lint

# Build for production
npm run build

# Run production server
npm start
```

## Environment Variables

Copy `.env.example` to `.env` and configure:

```env
DATABASE_URL="postgresql://user:password@localhost:5432/research_app"
NEXTAUTH_URL="http://localhost:3000"
NEXTAUTH_SECRET="your-secret-key"
GOOGLE_CLIENT_ID=""
GOOGLE_CLIENT_SECRET=""
GITHUB_CLIENT_ID=""
GITHUB_CLIENT_SECRET=""
```

## Database Schema

- **User** - Authentication & profile
- **Document** - Research papers & slide decks (TipTap JSON content)
- **Template** - Reusable templates with categories
- **Export** - Export job tracking

## License

MIT