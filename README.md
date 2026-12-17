# Invox — Offline-first invoices, receipts & cloud sync

Made for Nigerian small businesses. Works offline. Encrypted cloud backup via Supabase with your 3-word phrase.

## Stack
- Pure HTML/CSS/JS (ES modules, no build)
- Supabase (auth + encrypted backup table, RLS)
- localStorage for data, AES-GCM for encryption

## 1. Supabase setup
1. Create a Supabase project.
2. **SQL Editor** → paste `schema.sql` → run.
3. **Authentication → Providers** → enable Email (magic link) and Phone (add Twilio/Termii).
4. **Authentication → URL Configuration**:
   - Site URL: `https://<user>.github.io/invox/`
   - Redirect URLs: `https://<user>.github.io/invox/auth-callback.html`
5. **Settings → API** → copy Project URL + publishable key into `js/config.js`.

## 2. Run locally
```bash
python3 -m http.server 8080
# open http://localhost:8080