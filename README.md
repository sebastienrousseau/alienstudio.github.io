<!-- SPDX-License-Identifier: Apache-2.0 OR MIT -->

<p align="center">
  <img src="https://cloudcdn.pro/alienstudio/v1/logos/alienstudio.svg" alt="Alien Studio logo" width="128" />
</p>

<h1 align="center">Alien Studio</h1>

<p align="center">
  An online gallery exploring the point where artificial intelligence and photography meet.
</p>

<p align="center">
  <a href="https://github.com/sebastienrousseau/alienstudio.github.io/actions"><img src="https://img.shields.io/github/actions/workflow/status/sebastienrousseau/alienstudio.github.io/quality-gate.yml?style=for-the-badge&logo=github" alt="Build" /></a>
  <a href="https://github.com/sebastienrousseau/alienstudio.github.io/releases"><img src="https://img.shields.io/github/v/release/sebastienrousseau/alienstudio.github.io?style=for-the-badge&color=fc8d62&logo=git" alt="Release" /></a>
  <a href="https://static-site-generator.com/"><img src="https://img.shields.io/badge/SSG-0.0.77-66c2a5?style=for-the-badge&labelColor=555555&logo=rust" alt="Built with SSG" /></a>
  <a href="https://scorecard.dev/viewer/?uri=github.com/sebastienrousseau/alienstudio.github.io"><img src="https://img.shields.io/ossf-scorecard/github.com/sebastienrousseau/alienstudio.github.io?style=for-the-badge&label=OpenSSF%20Scorecard&logo=openssf" alt="OpenSSF Scorecard" /></a>
</p>

---

## Contents

**Getting started**

- [Overview](#overview) — architecture and design principles
- [Quick Start](#quick-start) — build and serve locally in minutes

**Ecosystem & Architecture**

- [Features](#features) — core capabilities and performance highlights
- [Technology Stack](#technology-stack) — SSG, Rust, and modern web standards
- [Accessibility & Compliance](#accessibility--compliance) — WCAG 2.2 AAA and Lighthouse verification

**Operational**

- [Development](#development) — make targets, quality gates, and automated testing
- [Deployment](#deployment) — Cloudflare Workers static assets
- [Security](#security) — Subresource Integrity (SRI) and Content Security Policy (CSP)
- [License](#license) — dual Apache-2.0 and MIT licensing

---

## Overview

`alienstudio.github.io` is the source for [alienstudio.com](https://alienstudio.com/), a seven-collection AI photography gallery. It uses the editorial **Kairo** theme, **Static Site Generator (SSG)**, and **Skeletonic CSS 3.0.0**, with no runtime framework or tracking cookies.

![Alien Studio homepage using the Kairo editorial theme](_layouts/images/screenshot.webp)

---

## Quick Start

### Prerequisites

The ssg version is pinned in `mise.toml`. Install it with
[mise](https://mise.jdx.dev/):

```bash
mise install
```

### Local Build & Development

Clone the repository and compile the static assets:

```bash
git clone https://github.com/sebastienrousseau/alienstudio.github.io.git
cd alienstudio.github.io

# Build into public/ and publish a fresh copy in docs/
make build

# Preview the compiled site
python3 -m http.server 8101 --directory docs
```

---

## Features

- **Static Site Generator (SSG) Compilation**: High-throughput Markdown and Tera template processing with pre-rendered HTML.
- **Kairo Editorial Theme**: Oversized typography, cinematic photography, and responsive collection grids adapted from the SSG theme gallery.
- **Subresource Integrity (SRI)**: SHA-384 cryptographic hashing on all external and internal stylesheets and scripts.
- **Content Security Policy (CSP)**: Hardened security headers restricting unvetted origins while permitting high-performance execution.
- **Full Client Search Engine**: Instant multi-term indexing and live modal search via `search-index.json`.
- **System Theme Auto-Detection**: Instant switching between Light, Dark, and System modes with zero visual flash.
- **WCAG 2.2 AAA Foundation**: AAA contrast, full keyboard navigation, ARIA landmarks, and semantic heading hierarchies.
- **Responsive Photography**: Locally optimized hero and collection-preview assets plus native lazy loading for all 185 gallery images.

---

## Technology Stack

| Component | Technology | Description |
|---|---|---|
| **Static Engine** | [Static Site Generator (SSG)](https://static-site-generator.com/) | High-speed Rust static site generator |
| **Design Framework** | [Skeletonic CSS 3.0.0](https://skeletonic.com/) | Lightweight, accessible, zero-dependency CSS foundation |
| **Icons & Assets** | [CloudCDN](https://cloudcdn.pro) | Distributed edge CDN for SVG vector assets |
| **Runtime** | Vanilla ECMAScript | Zero runtime framework overhead |

## Accessibility & Compliance

The generated site is checked with SSG's 10-pillar quality gate, axe across desktop/mobile and light/dark modes, and Lighthouse. The homepage and the largest 44-image collection each score 100 in Lighthouse Performance, Accessibility, Best Practices, and SEO when served with production-equivalent compression and cache headers.

---

## Development

Run automated regression tests and the 10-pillar quality audit:

```bash
# Build with the ssg pinned in mise.toml
make build

# Run contrast, frontmatter, and regression gates
make audit
```

---

## Deployment

The committed site in `docs/` is served from Cloudflare Workers static
assets (`wrangler.jsonc`, `.github/workflows/deploy-cloudflare.yml`):

- a pull request dry-runs the deploy, with no credentials;
- a push to a `feat/**` branch deploys a preview to workers.dev;
- a push to `main` deploys production at alienstudio.com.

`worker/notFound.js` answers unknown paths with the 404 page and a 404
status, and `docs/_headers` (written by ssg) adds the security headers.
CI fails when the ssg pin is not the latest release or did not build
`docs/` (`scripts/check-ssg-pin.py`), and runs axe-core on every page.

Every page's CSP allows only same-origin scripts. If Cloudflare Bot
Fight Mode (JavaScript detections) is on for the zone, Cloudflare injects
an inline script that changes on every request, so no CSP hash can allow
it: the browser blocks it and logs an error. Keep JavaScript detections
off for alienstudio.com.

---

## Security

Every deployment adheres to strict security and integrity standards:

- **Zero Inline Code Execution**: All scripts are isolated and digest-verified.
- **Cryptographic Asset Integrity**: Guaranteed Subresource Integrity via SHA-384 digests.
- **Privacy by Default**: No user tracking, analytics cookies, or third-party fingerprinting.

---

## License

Copyright © 2024 - 2026 Sebastien Rousseau. All rights reserved.

Licensed under the Apache License, Version 2.0 or the MIT license at your option.
