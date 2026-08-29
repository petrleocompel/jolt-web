# Jolt Remote — marketing site

Static landing page, privacy policy and support page for the **Jolt Remote** iOS app —
an independent companion for Pavlok wearables.

Deployed at **<https://joltremote.eu>**.

Three pages, zero JavaScript, styled with **Tailwind CSS v4** via the standalone CLI.

```
jolt-web/
├── index.html            # Landing page (hero + features + pokes + how-it-works)
├── privacy/index.html    # Privacy policy      → served at /privacy/
├── support/index.html    # Support page        → served at /support/
├── screenshots/          # App Store screenshots (add real ones here)
├── src/input.css         # Tailwind entry point + Jolt theme tokens
├── dist/output.css       # Built CSS (generated; git-ignored)
├── Dockerfile            # Build CSS → serve static with nginx
├── deploy/
│   ├── docker-compose.yml  # nginx service + Traefik labels (joltremote.eu)
│   └── nginx.conf          # clean URLs, caching, gzip
├── .gitlab-ci.yml        # build → container → deploy (mirrors jolt-server)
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

Then open `index.html` (or `privacy/index.html`, `support/index.html`) directly, or with
any static server (`npx serve .`, `python3 -m http.server`, etc.).

## Build for production

```sh
npm run build    # minified dist/output.css
```

After the build the folder is fully static — drop `index.html`, `privacy/`, `support/`,
`screenshots/` and `dist/` onto any static host.

## Deployment

Same shape as `jolt-server`: GitLab CI builds an **nginx Docker image** with the static
site baked in, pushes it to the project registry, and a deploy job on the shared `test`
runner pulls it and brings up the container with **Traefik** labels for
`joltremote.eu`. See [`.gitlab-ci.yml`](.gitlab-ci.yml) and
[`deploy/docker-compose.yml`](deploy/docker-compose.yml).

On every push to `main`: `container` builds + pushes the image, then `deploy to prod`
runs `docker compose -p jolt_web up -d`. Traefik terminates TLS and routes
`Host(joltremote.eu)` to the container's published port `7386`.

**Prerequisite (infra, not CI):** `joltremote.eu` must resolve to the deploy host and
Traefik must be able to issue a cert for it (HTTP-01). The API (`jolt-server`) lives
separately at `jolt.example.com`.

Build and run the image locally:

```sh
docker build -t jolt-web .
docker run --rm -p 8080:80 jolt-web
# open http://localhost:8080
```

The App Store Connect URLs are managed by fastlane in the app repo
(`fastlane/metadata/en-US/`):

- `marketing_url.txt` → `https://joltremote.eu`
- `privacy_url.txt` → `https://joltremote.eu/privacy`
- `support_url.txt` → `https://joltremote.eu/support`

## Screenshots

`screenshots/` is empty for now — the hero uses an on-brand rendered mock rather than a
placeholder image. Drop real App Store PNGs in here and wire them into a screenshots
section when v1 assets are final.

## Tailwind theme

Jolt's electric-green palette and fonts live in [`src/input.css`](src/input.css) inside
the `@theme { … }` block. Tailwind v4 reads tokens from there directly — no
`tailwind.config.js` needed.

---

Independent project by [Peelco](https://peelco.cz). Not affiliated with or endorsed by
Pavlok Inc.
