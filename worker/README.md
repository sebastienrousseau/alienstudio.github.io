<!-- SPDX-License-Identifier: Apache-2.0 OR MIT -->
# worker

The Worker deployed with the static site in `docs/` (see
`wrangler.jsonc`). Static assets serve every file that exists. The Worker
runs only for a path with no asset, and for `/404` and `/404/`. It answers
with the 404 page and a 404 status.
