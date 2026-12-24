# Jhotpot Live

A responsive static sports website starter for GitHub Pages.

## Included
- Dark responsive sports homepage
- Cricket / Football / Other filters
- Event cards
- HLS.js player for an HTTPS HLS stream that you are authorized to use
- Demo event-card editor stored locally in the current browser

## Important limitations
- No live sports channels or match streams are bundled.
- The event editor uses browser localStorage; it is not a shared admin panel.
- GitHub Pages hosts static files only. It does not run Python/FastAPI.
- Stream playback depends on provider permissions, CORS, tokens, DRM, browser support and network quality.

## Preview locally
Open `index.html` in a modern browser. For best HLS testing, use a local static server or GitHub Pages and an authorized HTTPS HLS test stream.

## Publish with GitHub Pages
1. Create a public GitHub repository named `jhotpot-live`.
2. Upload `index.html` to the repository root.
3. Open Settings -> Pages.
4. Under Build and deployment, choose Deploy from a branch.
5. Select `main` and `/ (root)`, then Save.
6. GitHub will show the published URL.

## Connect your domain later
In Settings -> Pages, enter your domain after configuring the DNS records required by GitHub Pages. Follow the exact DNS instructions shown by GitHub for your domain. Do not change DNS until you are ready.
