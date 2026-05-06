@echo off
cd /d d:\affordmed
copy backend\package-lock.json notification_app_be\package-lock.json
robocopy backend\node_modules notification_app_be\node_modules /E /NFL /NDL /NJH /NJS
rmdir backend /s /q
rmdir frontend /s /q
dir /B
