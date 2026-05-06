# Web Search Curler Skill

Use this skill when the user needs current public web information and browser automation is unnecessary. Prefer direct HTTP requests with `curl` so the search is fast, reproducible, and easy to audit.

## Operating Rules

- Start with a narrow search query and fetch only the pages needed to answer the user.
- Use official, primary, or high-reputation sources whenever possible.
- Capture source URLs and retrieval commands so the answer can be traced.
- Prefer lightweight endpoints and text-friendly pages over full browser sessions.
- Avoid downloading large binaries, media files, or unrelated assets.
- Follow redirects with `curl -L`, fail loudly with `--fail`, and use short timeouts.
- Quote only short excerpts. Summarize the rest in your own words.

## Recommended Command Pattern

Use the helper script when available:

```bash
scripts/search.sh "search terms"
scripts/fetch.sh "https://example.com/page"
```

If running `curl` directly, use this baseline:

```bash
curl -L --fail --silent --show-error --max-time 20 --compressed "https://example.com"
```

## Search Workflow

1. Translate the user's request into 2-4 precise search queries.
2. Fetch a search result page or a known source page with `curl`.
3. Extract candidate links and choose the smallest reliable source set.
4. Fetch each selected page with the baseline curl flags.
5. Answer with cited URLs, dates when relevant, and a clear distinction between facts and inference.

## Safety

Do not send credentials, cookies, private tokens, or local files through curl. Do not bypass paywalls, access controls, robots restrictions, or rate limits. If a source blocks simple HTTP retrieval, choose another reliable source or ask to use a browser-capable tool.
