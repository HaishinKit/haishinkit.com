# 📡 haishinkit.com

The HaishinKit landing page. Static HTML and CSS; no installation or build step required.

## 👀 Local preview

Serve this directory with a static HTTP server. The stylesheet and favicon use root-relative URLs, so preview through HTTP rather than opening the HTML file directly.

## 🚀 GitHub Pages

The tracked `.github/workflows/static.yml` deploys this directory to GitHub Pages on pushes to `main` or manual runs. In Settings → Pages, select **GitHub Actions** as the source. The custom domain is `haishinkit.com`, matching `CNAME`.

## 📝 Content and search

- All navigation, SDK descriptions and FAQ answers are present in the initial HTML; no JavaScript is required.
- The canonical URL, Open Graph tags, sitemap and robots declaration use `https://haishinkit.com/`.
- JSON-LD describes the organization, website and four SDK source repositories. It reflects visible content and does not invent ratings or imply rich-result eligibility.
- Link to [KaiwaKit](https://github.com/shogo4405/KaiwaKit), an experimental Swift and Kotlin voice conversation library built on HaishinKit.
- Link to [VQMetrix](https://github.com/HaishinKit/VQMetrix), video quality development tools for macOS and Android workflows built on HaishinKit.
- Keep platform support and protocol maturity aligned with each SDK's README. Keep Flutter development status, Swift WHIP/WHEP alpha status and the .NET preview label visible. The .NET card links to NuGet and the SDK guide on GitHub.
- SDK versions and installation requirements are linked to their source repositories to avoid stale release numbers on this page.
- The hero graphic is an illustration of a streaming pipeline, not a functioning live stream or performance measurement.

Google Search's AI features use the same core SEO requirements as Search: crawlable pages, useful visible content and accurate metadata. Indexing, ranking and AI citations are not guaranteed. `llms.txt` is not required by Google for its AI search features.

References: [Google AI features](https://developers.google.com/search/docs/appearance/ai-features), [crawlable links](https://developers.google.com/search/docs/crawling-indexing/links-crawlable), [GitHub Pages custom domains](https://docs.github.com/en/pages/configuring-a-custom-domain-for-your-github-pages-site).

## 📊 Library comparison

The English and Japanese landing pages include a Swift/Kotlin library comparison at
`#comparison`. Keep the root and `/en/` HTML identical and update `/ja/` together.
Each comparison records its check date and immutable SDK source revisions. Verify
transport-specific codec directions against those revisions; standalone codec modules
and sample features do not establish transport support. Development `main` capabilities
must remain distinct from published releases. Keep optional modules, device constraints,
and alpha/experimental status visible when updating the table.

## MCP introduction

Keep the English root and `/en/` pages identical and update Japanese together. The MCP section describes the optional Swift package and Android `mcp` library module separately from application-owned sample tools, links the pending sample PRs, and labels the untagged package and documentation as development versions. Publish the documentation integration before this page so its API guide link resolves.
