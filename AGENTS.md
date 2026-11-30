# Agent notes

Read `README.md` first. The site is static HTML with Tailwind CSS v4: `npm ci && npm run build`
must pass. Keep links root-relative (`/`, `/privacy/`), never `…/index.html`.

The privacy policy (`privacy/index.html`) is what the App Store and Google Play listings link
to. Change it only to match what the apps actually do, and update its "last updated" date.

## Remotes and deploys

- GitHub is the public repository; pull requests go there. Every push to `main` publishes
  `ghcr.io/petrleocompel/jolt-web:latest`, which joltremote.eu runs.
- If you are petrleocompel's agent: `origin` in this clone is his private GitLab and `github` is
  the public repository. Push every `main` commit to both
  (`git push origin main && git push github main`), and push to `github` only `main` and
  release tags.
