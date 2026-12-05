# SPDX-License-Identifier: Apache-2.0 OR MIT
# Semantic Version: v0.0.4
.PHONY: all build audit test contrast validate seo compress prune clean help

all: build

help:
	@echo "Available Makefile targets:"
	@echo "  make build      - Compile static site using Rust static-site-generator"
	@echo "  make audit      - Run WCAG 2.2 AAA (Pa11y) and Lighthouse audits"
	@echo "  make seo        - Check canonical links, sitemap, hreflang and og:url in docs/"
	@echo "  make contrast   - Verify color tokens against WCAG 2.2 AAA math ratios"
	@echo "  make validate   - Validate Markdown frontmatter schema integrity"
	@echo "  make compress   - Pre-compress static output with Brotli, Zstd & Gzip"
	@echo "  make prune      - Deterministically delete merged local/remote branches"
	@echo "  make clean      - Remove build artifacts and temporary files"

# Build with the ssg pinned in mise.toml (mise install puts it on PATH)
# into public/ (not committed), then publish a fresh copy in docs/.
build:
	@command -v ssg >/dev/null 2>&1 || { echo "ssg required: mise install (ssg is pinned in mise.toml)"; exit 1; }
	@rm -rf public
	@ssg build -f ssg.toml
	@# docs/ is rebuilt from scratch so no stale fingerprinted file is served.
	@rm -rf docs && mkdir docs && cp -R public/. docs/
	@# ssg writes CNAME as a DNS zone line; keep the bare host.
	@echo alienstudio.com > docs/CNAME
	@# ssg's build caches and sidecars are not part of the site.
	@rm -rf docs/.meta docs/.ssg docs/.ssg-cache docs/.ssg-plugin-cache.json
	@# Cloudflare applies _headers, and ssg's CSP there allows only 'self'
	@# scripts. This zone injects Cloudflare's inline bot-detection script
	@# into every page, so that policy blocks it and each page logs a CSP
	@# error (a Lighthouse Best Practices failure). Ship without it; the
	@# pages' meta CSP, which allows it, stays in force (ssg plan F46).
	@rm -f docs/_headers

audit: contrast validate seo
	@if pa11y-ci --version >/dev/null 2>&1; then \
		pa11y-ci --config .pa11yci; \
	fi
	@/usr/bin/python3 scripts/regression-test.py

seo:
	@/usr/bin/python3 scripts/check-seo.py docs https://alienstudio.com

contrast:
	@/usr/bin/python3 scripts/audit-contrast.py

validate:
	@/usr/bin/python3 scripts/validate-frontmatter.py

compress:
	@bash scripts/compress-assets.sh docs

prune:
	@bash scripts/prune-branches.sh origin

clean:
	@rm -rf public dist .cache coverage *.log
	@echo "Workspace cleaned."
