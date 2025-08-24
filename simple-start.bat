@echo off
echo Installing dependencies...
npm install
cd server && npm install && cd ..
cd client && npm install && cd ..
echo.
echo Starting the app...
npm run dev

