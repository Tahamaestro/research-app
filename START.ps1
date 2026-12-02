#!/usr/bin/env pwsh
# Research App - Quick Start PowerShell Script
# Right-click this file and choose "Run with PowerShell"

Set-Location $PSScriptRoot

Write-Host "============================================" -ForegroundColor Cyan
Write-Host "Research App - Quick Start" -ForegroundColor Cyan
Write-Host "============================================"
Write-Host ""

# Check for PostgreSQL
Write-Host "[1/4] Checking for PostgreSQL..." -ForegroundColor Yellow
try {
    psql --version | Out-Null
    Write-Host "PostgreSQL found." -ForegroundColor Green
} catch {
    Write-Host "PostgreSQL not found in PATH." -ForegroundColor Red
    Write-Host "Please install PostgreSQL and add it to PATH, or use Docker:" -ForegroundColor Yellow
    Write-Host "  docker run --name postgres -e POSTGRES_PASSWORD=postgres -e POSTGRES_DB=research_app -p 5432:5432 -d postgres"
    Write-Host ""
    Read-Host "Press Enter to exit"
    exit 1
}

# Create database
Write-Host ""
Write-Host "[2/4] Creating database if not exists..." -ForegroundColor Yellow
try {
    psql -U postgres -c "CREATE DATABASE research_app;" 2>$null
    Write-Host "Database ready." -ForegroundColor Green
} catch {
    Write-Host "Database already exists or error (continuing...)" -ForegroundColor Yellow
}

# Generate Prisma client
Write-Host ""
Write-Host "[3/4] Generating Prisma client..." -ForegroundColor Yellow
try {
    npx prisma generate
    Write-Host "Prisma client generated." -ForegroundColor Green
} catch {
    Write-Host "Failed to generate Prisma client." -ForegroundColor Red
    Read-Host "Press Enter to exit"
    exit 1
}

# Push database schema
Write-Host ""
Write-Host "[4/4] Pushing database schema..." -ForegroundColor Yellow
try {
    npx prisma db push
    Write-Host "Database schema pushed." -ForegroundColor Green
} catch {
    Write-Host "Failed to push database schema." -ForegroundColor Red
    Read-Host "Press Enter to exit"
    exit 1
}

Write-Host ""
Write-Host "============================================" -ForegroundColor Cyan
Write-Host "Setup complete! Starting dev server..." -ForegroundColor Cyan
Write-Host "============================================"
Write-Host ""
Write-Host "Open http://localhost:3000 in your browser" -ForegroundColor Green
Write-Host "Press Ctrl+C to stop the server" -ForegroundColor Yellow
Write-Host ""

npx next dev