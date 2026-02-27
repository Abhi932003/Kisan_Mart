@echo off
TITLE Laravel Clean Start Script

echo =====================================================
echo LARAVEL CLEAN START SCRIPT
echo =====================================================
echo.
echo This script will:
echo  1. Stop all PHP processes
echo  2. Delete SQLite database and journal files
echo  3. Clear all Laravel caches
echo  4. Create a fresh database
echo  5. Run migrations
echo  6. Start the Laravel development server
echo.
echo Press CTRL+C to abort or any key to continue...
pause > nul

echo.
echo Stopping any running PHP processes...
taskkill /F /IM php.exe /T 2>NUL

echo.
echo Waiting for processes to terminate...
timeout /t 3 > nul

echo.
echo Creating backup of current database (if it exists)...
if exist "database/database.sqlite" (
    copy "database/database.sqlite" "database/database.sqlite.bak.%date:~-4,4%%date:~-7,2%%date:~-10,2%"
)

echo.
echo Removing SQLite database and journal files...
if exist "database/database.sqlite" del /F "database/database.sqlite"
if exist "database/database.sqlite-shm" del /F "database/database.sqlite-shm" 
if exist "database/database.sqlite-wal" del /F "database/database.sqlite-wal"

echo.
echo Clearing Laravel cache files...
del /F /S /Q storage\framework\cache\data\* 2>NUL
del /F /S /Q storage\framework\views\* 2>NUL
del /F /S /Q storage\framework\sessions\* 2>NUL
mkdir storage\framework\cache\data 2>NUL
mkdir storage\framework\views 2>NUL
mkdir storage\framework\sessions 2>NUL

echo.
echo Creating fresh database file...
type nul > database\database.sqlite

echo.
echo Clearing Laravel application cache...
php -c php.ini artisan config:clear
php -c php.ini artisan cache:clear
php -c php.ini artisan view:clear
php -c php.ini artisan route:clear

echo.
echo Running migrations...
php -c php.ini artisan migrate --force

echo.
echo =====================================================
echo STARTING LARAVEL SERVER
echo =====================================================
echo.
php -c php.ini artisan serve 