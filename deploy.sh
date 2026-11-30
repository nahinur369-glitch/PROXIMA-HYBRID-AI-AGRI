#!/usr/bin/env bash
set -e
echo "Deploying PROXIMA to Firebase Hosting..."
npx -y firebase-tools@latest login
npx -y firebase-tools@latest deploy --only hosting,firestore:rules
