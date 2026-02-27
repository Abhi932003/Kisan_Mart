@echo off
echo Stopping any running PHP processes...
taskkill /F /IM php.exe /T

echo Waiting a moment for processes to close properly...
timeout /t 3

echo Clearing SQLite journal files if they exist...
if exist "database/database.sqlite-shm" (
    del "database/database.sqlite-shm"
)
if exist "database/database.sqlite-wal" (
    del "database/database.sqlite-wal"
)

echo Clearing Laravel cache files...
del /F /S /Q storage\framework\cache\*
del /F /S /Q storage\framework\views\*
del /F /S /Q storage\framework\sessions\*
mkdir storage\framework\cache 2>NUL
mkdir storage\framework\views 2>NUL
mkdir storage\framework\sessions 2>NUL

echo Clearing Laravel cache...
php -c php.ini artisan config:clear
php -c php.ini artisan cache:clear
php -c php.ini artisan view:clear
php -c php.ini artisan route:clear

echo Starting Laravel development server with custom configuration...
php -c php.ini artisan serve 