@echo off
setlocal enabledelayedexpansion

cd /d "%~dp0"

title Research App - Auto Setup
color 0A

echo ============================================================
echo   Research App - Smart Auto-Setup
echo ============================================================
echo.

:: ============================================================
:: CHECK: Node.js / npm
:: ============================================================
echo [1/6] Checking Node.js...
where node >nul 2>&1
if errorlevel 1 (
    echo.
    echo ERROR: Node.js not found!
    echo Please install from: https://nodejs.org/
    echo.
    echo Opening download page...
    start "" "https://nodejs.org/"
    pause
    exit /b 1
)
node --version
npm --version
echo.

:: ============================================================
:: CHECK: Dependencies installed
:: ============================================================
echo [2/6] Checking dependencies...
if not exist "node_modules" (
    echo Installing npm packages (this may take a minute)...
    npm install
    if errorlevel 1 (
        echo Failed to install dependencies
        pause
        exit /b 1
    )
) else (
    echo Dependencies already installed
)
echo.

:: ============================================================
:: DATABASE: Try Docker PostgreSQL, fallback to SQLite
:: ============================================================
echo [3/6] Setting up database...

:: Try Docker first
docker --version >nul 2>&1
if not errorlevel 1 (
    echo Docker found - attempting PostgreSQL container...

    :: Check if container exists
    docker ps -a --format "{{.Names}}" | findstr /r "^postgres$" >nul
    if errorlevel 1 (
        echo Creating new PostgreSQL container...
        docker run --name postgres -e POSTGRES_PASSWORD=postgres -e POSTGRES_DB=research_app -p 5432:5432 -d postgres:16
        if errorlevel 1 (
            echo Docker run failed, falling back to SQLite...
            goto :USE_SQLITE
        )
        echo Waiting for PostgreSQL to be ready...
        timeout /t 8 /nobreak >nul
    ) else (
        echo Starting existing PostgreSQL container...
        docker start postgres >nul 2>&1
        timeout /t 3 /nobreak >nul
    )

    :: Verify PostgreSQL is accepting connections
    echo Checking PostgreSQL connection...
    for /l %%i in (1,1,10) do (
        docker exec postgres pg_isready -U postgres >nul 2>&1
        if not errorlevel 1 (
            echo PostgreSQL is ready!
            set USE_POSTGRES=1
            goto :DB_READY
        )
        timeout /t 2 /nobreak >nul
    )
    echo PostgreSQL not responding, falling back to SQLite...
) else (
    echo Docker not installed
)

:USE_SQLITE
echo.
echo ============================================================
echo   Using SQLite (no Docker/PostgreSQL required)
echo ============================================================
echo.

:: Update schema to use SQLite
if not exist "prisma\schema.prisma.bak" copy "prisma\schema.prisma" "prisma\schema.prisma.bak" >nul

powershell -Command "
    $content = Get-Content 'prisma\schema.prisma' -Raw
    $content = $content -replace 'provider = \"postgresql\"', 'provider = \"sqlite\"'
    $content = $content -replace 'url\s*=\s*env\(\"DATABASE_URL\"\)', 'url = \"file:./dev.db\"'
    Set-Content 'prisma\schema.prisma' $content
" 2>nul

if errorlevel 1 (
    echo PowerShell failed, trying alternative...
    echo provider = "sqlite" > prisma\schema.tmp
    echo url      = "file:./dev.db" >> prisma\schema.tmp
    type prisma\schema.prisma | findstr /v "provider = " | findstr /v "url      = " >> prisma\schema.tmp
    move /y prisma\schema.tmp prisma\schema.prisma >nul
)

set USE_POSTGRES=0

:DB_READY
echo.

:: ============================================================
:: PRISMA: Generate client & push schema
:: ============================================================
echo [4/6] Generating Prisma client...
npx prisma generate
if errorlevel 1 (
    echo Prisma generate failed
    pause
    exit /b 1
)

echo [5/6] Pushing database schema...
npx prisma db push --accept-data-loss
if errorlevel 1 (
    echo Schema push failed
    pause
    exit /b 1
)

:: Seed templates if using SQLite (first run)
if "%USE_POSTGRES%"=="0" (
    echo Seeding templates...
    npx tsx prisma/seed.ts 2>nul || echo Seed skipped (tsx not available or already seeded)
)

echo.

:: ============================================================
:: START: Launch dev server
:: ============================================================
echo [6/6] Starting development server...
echo.
echo ============================================================
echo   READY! Opening http://localhost:3000
echo ============================================================
echo.

:: Open browser after short delay
ping -n 4 127.0.0.1 >nul
start "" "http://localhost:3000"

:: Start Next.js dev server
npx next dev

:: Keep window open if server stops
echo.
echo Server stopped. Press any key to exit...
pause >nul