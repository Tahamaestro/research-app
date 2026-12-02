@echo off
cd /d "%~dp0"

echo ============================================
echo Research App - Quick Start
echo ============================================
echo.

echo [1/4] Checking for PostgreSQL...
psql --version >nul 2>&1
if errorlevel 1 (
    echo PostgreSQL not found in PATH.
    echo Please install PostgreSQL and add it to PATH, or use Docker:
    echo   docker run --name postgres -e POSTGRES_PASSWORD=postgres -e POSTGRES_DB=research_app -p 5432:5432 -d postgres
    echo.
    pause
    exit /b 1
)
echo PostgreSQL found.

echo.
echo [2/4] Creating database if not exists...
psql -U postgres -c "CREATE DATABASE research_app;" 2>nul || echo Database already exists or error (continuing...)

echo.
echo [3/4] Generating Prisma client...
npx prisma generate
if errorlevel 1 (
    echo Failed to generate Prisma client.
    pause
    exit /b 1
)

echo.
echo [4/4] Pushing database schema...
npx prisma db push
if errorlevel 1 (
    echo Failed to push database schema.
    pause
    exit /b 1
)

echo.
echo ============================================
echo Setup complete! Starting dev server...
echo ============================================
echo.
echo Open http://localhost:3000 in your browser
echo Press Ctrl+C to stop the server
echo.

npx next dev