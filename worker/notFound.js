// SPDX-License-Identifier: Apache-2.0 OR MIT
// Runs for a path no asset matches, and for /404 and /404/
// (assets.run_worker_first in wrangler.jsonc). It answers with the site's
// 404 page and a 404 status: served as a plain asset, /404/ would answer
// 200, which search engines report as a soft 404.
export default {
  async fetch(request, env) {
    const page = await env.ASSETS.fetch(new URL("/404/", request.url));
    return new Response(page.body, { status: 404, headers: page.headers });
  },
};
