# Jolt Remote — marketing site

Static landing page, privacy policy and support page for **Jolt Remote**, the iPhone,
iPad and Android app — an independent companion for Pavlok wearables. The pages link to
all four public repositories: `jolt-ios`, `jolt-android`, `jolt-server` and `jolt-relay`.

Live at **<https://joltremote.eu>**.

Three pages, zero JavaScript, styled with **Tailwind CSS v4** via the standalone CLI.

```
jolt-web/
├── index.html            # Landing page (hero, features, pokes, notifications, open source)
├── privacy/index.html    # Privacy policy      → served at /privacy/
├── support/index.html    # Support page        → served at /support/
├── screenshots/          # App Store screenshots (add real ones here)
├── src/input.css         # Tailwind entry point + Jolt theme tokens
├── dist/output.css       # Built CSS (generated; git-ignored)
├── Dockerfile            # Build CSS → serve static with nginx
├── deploy/
│   ├── docker-compose.yml  # run the published image on port 8080
│   └── nginx.conf          # clean URLs (…/index.html → …/), caching, gzip
├── .github/workflows/    # CI build check; image to GHCR
└── package.json          # Tailwind v4 CLI build scripts
```

The privacy and support pages are directory-index files so they serve at the exact
extensionless URLs the App Store metadata points at (`/privacy`, `/support`).

## Setup

Requires Node.js 20+.

```sh
npm install
```

## Develop

```sh
npm run dev      # tailwind watcher, rebuilds dist/output.css on save
```

Then serve the folder with any static server (`npx serve .`, `python3 -m http.server`,
etc.). Links and assets are root-relative (`/`, `/privacy/`, `/dist/output.css`), so opening
the files straight from disk does not work.

## Build for production

```sh
npm run build    # minified dist/output.css
```

After the build the folder is fully static — drop `index.html`, `privacy/`, `support/`,
`screenshots/` and `dist/` onto any static host.

## Deployment

GitHub Actions ([`.github/workflows/docker.yml`](.github/workflows/docker.yml)) build an
**nginx image** with the static site baked in and publish it as
`ghcr.io/petrleocompel/jolt-web`, for linux/amd64 and linux/arm64:

- every push to `main` publishes `latest` and `sha-<commit>`,
- a `v*` tag also publishes its version.

joltremote.eu runs `latest`; redeploying means pulling it again. To run it yourself, see
[`deploy/docker-compose.yml`](deploy/docker-compose.yml): it serves the site on port 8080,
behind whatever reverse proxy terminates TLS.

Build and run the image locally:

```sh
docker build -t jolt-web .
docker run --rm -p 8080:80 jolt-web
# open http://localhost:8080
```

The App Store Connect URLs are managed by fastlane in the
[iOS app repository](https://github.com/petrleocompel/jolt-ios) (`fastlane/metadata/en-US/`):

- `marketing_url.txt` → `https://joltremote.eu/`
- `privacy_url.txt` → `https://joltremote.eu/privacy/`
- `support_url.txt` → `https://joltremote.eu/support/`

## Screenshots

`screenshots/` holds the iPhone screenshots shown on the landing page.

## Tailwind theme

Jolt's electric-green palette and fonts live in [`src/input.css`](src/input.css) inside
the `@theme { … }` block. Tailwind v4 reads tokens from there directly — no
`tailwind.config.js` needed.

---

Independent project by [Peelco](https://peelco.cz). Not affiliated with or endorsed by
Pavlok Inc.
