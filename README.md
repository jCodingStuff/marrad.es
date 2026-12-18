# marrad.es

This repository holds the code for [my website](https://marrad.es).

## Build and develop

Install Node.js 20.19 or later and the [Typst CLI](https://typst.app/open-source/) on `PATH`. The CV uses the New Computer Modern font bundled with Typst. The CV build has been verified with Typst 0.15.1.

Create `.env.pro` with `SITE_URL=https://marrad.es` for a production build. Create `.env.dev` (which can be empty) for local development and preview.

```sh
npm ci
npm run build
npm run preview
```

The build writes the site to `dist/`. For a local staging build with `npm run build-pre`, keep `.env.pro` in place and set `SITE_URL`, `USER`, `PASSWORD`, and `HTPASSWD_PATH` in `.env.pre`. The staging URL overrides the production URL for that build.

Edit `cv/cv-en.typ` for the English CV and `cv/cv-es.typ` for the Spanish CV. They share `cv/layout.typ`. The build writes `cv_julian_marrades.pdf` and `cv_julian_marrades_es.pdf` under `dist/assets/docs/`. `npm start` serves both PDFs and recompiles them when a Typst source file changes.

## Deploy the site

GitHub Actions deploys `main` to production and `dev` to the password-protected preview. It builds on an Ubuntu runner and uploads the contents of `dist/` over SFTP. Each hosting account needs write access to its web root and support for SFTP public-key authentication.

In **Settings → Environments**, restrict `production` to `main` and `pre` to `dev`. Set the following values in each environment.

| Setting | Type | Value |
| --- | --- | --- |
| `SITE_URL` | Variable | The environment's HTTPS URL without a trailing slash. Production uses `https://marrad.es`. |
| `SFTP_HOST` | Variable | Hosting provider's SFTP hostname |
| `SFTP_PORT` | Variable | SFTP port, defaults to `22` |
| `SFTP_USER` | Variable | SFTP account for the site |
| `SFTP_WEB_ROOT` | Variable | Absolute path to this environment's web root as seen by the SFTP account |
| `SFTP_KNOWN_HOSTS` | Variable | OpenSSH `known_hosts` line for the server, verified against the hosting provider's host key fingerprint |
| `SFTP_PRIVATE_KEY` | Secret | Private key for the deployment account. Register the corresponding public key with the hosting provider. |

Use a dedicated key pair for each environment. To find `SFTP_WEB_ROOT`, connect with `sftp` using the deployment account, `cd` into the directory that should contain `index.html`, and use the absolute path returned by `pwd`.

Set these additional values in `pre` for Apache Basic Auth.

| Setting | Type | Value |
| --- | --- | --- |
| `HTPASSWD_PATH` | Variable | Absolute path Apache uses to read `.htpasswd` in the preview web root. This is the server filesystem path, which can differ from the SFTP path. |
| `PREVIEW_USER` | Secret | Username for viewing the preview |
| `PREVIEW_PASSWORD` | Secret | Password for viewing the preview |

The upload overwrites matching files, including `.htaccess`, and leaves other remote files in place. Before the first deploy, check whether the live `.htaccess` contains hosting-specific rules that need to be added to the site build. GitHub Actions checks the English and Spanish home pages and compares both published CVs with the build output. It also checks that the preview requires authentication. Use **Actions → Deploy site → Run workflow** on the environment's branch to retry a deployment.
