@echo off
echo Stopping any running PHP processes...
taskkill /F /IM php.exe /T

echo Waiting a moment for processes to close properly...
timeout /t 3

echo Backing up database (if it exists)...
if exist "database/database.sqlite" (
    copy "database/database.sqlite" "database/database.sqlite.bak"
)

echo Removing old database...
if exist "database/database.sqlite" (
    del "database/database.sqlite"
)
if exist "database/database.sqlite-shm" (
    del "database/database.sqlite-shm"
)
if exist "database/database.sqlite-wal" (
    del "database/database.sqlite-wal"
)

echo Creating fresh database...
type nul > "database/database.sqlite"

echo Running migrations...
php artisan migrate --force

echo Database reset complete!
echo Now you can run the server with: run-server.bat 