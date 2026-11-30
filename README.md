# PROXIMA — Intelligence Beyond Connectivity

Hybrid AI Agricultural Intelligence Platform built for the **#BuildHybridAI** hackathon.

## Architecture
- **Cloud AI (`Cloud AI · Firebase`)**: Official Firebase Web SDK `v13.4.0` (`firebase/ai` with `GoogleAIBackend`, `InferenceMode`, `inCloudParams`, and `onDeviceParams`), Firebase Auth, Cloud Firestore, Firebase Remote Config, and Firebase App Check.
- **On-Device Neural AI (`Local AI · Verified`)**: Chrome Built-in AI Prompt API (`window.LanguageModel` / Gemini Nano) with safe zero-download availability probing (`availability()`), user-activated inference, and `response.inferenceSource` reporting.
- **Offline Knowledge Base (`Offline Knowledge Base`)**: 8 curated agricultural guides (BRRI, IRRI, FAO, BARC, AIS `16123`), typo/Banglish-tolerant intent routing, and Service Worker (`public/sw.js`) app-shell caching so the site works offline after first visit.
- **Basic Image Processing (`Basic Image Processing (Non-AI)`)**: Honest `<canvas>` HSV colorimetry fallback when AI vision is unavailable.

## Project Structure
```text
proxima-deploy/
├── public/
│   ├── index.html             # Complete PROXIMA web application
│   ├── sw.js                  # Offline-first Service Worker
│   └── manifest.webmanifest   # PWA manifest
├── firebase.json              # Firebase Hosting + Permissions-Policy headers
├── .firebaserc                # Default Firebase project alias
├── firestore.rules            # Per-user authenticated Firestore rules
├── .env.example               # Public Firebase Web App config template
├── deploy.sh                  # macOS/Linux one-command deploy
└── deploy.bat                 # Windows 11 one-click deploy
```

## Public Cloud Deployment (Firebase Hosting — Free Spark Plan)
1. Unzip `proxima-deploy.zip` on your computer.
2. Open **Command Prompt / PowerShell** inside `proxima-deploy/`.
3. Log in and deploy (requires Node.js 18+):
   ```bash
   npx -y firebase-tools@latest login
   npx -y firebase-tools@latest deploy --only hosting,firestore:rules
   ```
   *(Or on Windows, double-click `deploy.bat`.)*
4. Firebase CLI will print your live public HTTPS URL:
   - `https://proxima-18589.web.app`
   - `https://proxima-18589.firebaseapp.com`

## Production Security & App Check Checklist
1. **Authorized Domains (Auth)**: In **Firebase Console → Build → Authentication → Settings → Authorized domains**, ensure `proxima-18589.web.app` and `proxima-18589.firebaseapp.com` are listed (Firebase adds them automatically).
2. **Firebase App Check (Before Jan 21, 2027)**:
   - Register a free **reCAPTCHA v3** site key at https://www.google.com/recaptcha/admin/create for `proxima-18589.web.app` and `proxima-18589.firebaseapp.com`.
   - Add that public `6L...` site key under **Firebase Console → Build → App Check → Apps → PROXIMA-WEB** and into `state.fb.appCheckKey` in `public/index.html`, then re-enable App Check enforcement.
3. **Never commit service account keys or private server secrets** into `public/` or `.env`.

## On-Device Gemini Nano Compatibility Note
- Works in **Desktop Chrome (139+ with Prompt API flag or 148+ stable)** on eligible hardware (≥22 GB free disk, >4 GB VRAM or 16 GB RAM) in a **top-level HTTPS tab** (provided by Firebase Hosting).
- Mobile browsers, Safari, Firefox, and cross-origin iframes without `allow="language-model"` report `Unsupported` honestly and fall back cleanly to Firebase Cloud AI or the Offline Knowledge Base.
