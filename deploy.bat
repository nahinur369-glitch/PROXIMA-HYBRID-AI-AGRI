@echo off
echo Deploying PROXIMA to Firebase Hosting...
call npx -y firebase-tools@latest login
call npx -y firebase-tools@latest deploy --only hosting,firestore:rules
pause
