# Zhiyuan Jin · portfolio

## Audit and scope

The redesign starts from main at ba54806. Recent changes updated the portrait, added Atlas-DeePC and replaced the CV. The existing Jekyll/al-folio site supports Markdown, Liquid and structured data. Keep that stack while evaluating this homepage. The custom HTML page uses layout none to avoid loading theme scripts or overriding gem files. Other pages still use the original theme.

Use \_pages/publications.md as the historical source for both manuscripts. The bibliography only contained one. The starter news posts are examples. The homepage uses preprint months from the arXiv identifiers and the email from the CV. Check review statuses, affiliation and email before launch.

## Visual conventions

Keep the opening personal and concise. Use Georgia with Times fallback for the name (64px maximum), section headings (36px) and research titles (27px). Helvetica Neue or Arial carries body text at 17px with 1.58 line height. On phones use 16px body copy and 31px section headings. No web font or script is required.

Use the variables in assets/portfolio/home.css. Warm paper #f8f7f3 and charcoal #252723 anchor the page. Muted #61645c and burnt orange #aa4900 improve small text contrast. Reserve orange for links and navigation emphasis. Separate sections with a single #d7d7cd rule.

Center a 944px column. Use roughly 4px increments, 8–12px within entries, 20–32px between related groups and 40–50px for section boundaries. Keep the portrait at 23% of desktop width. At 720px and below, pair it with the name and stack research entries. Preserve keyboard focus, visible inline links and generous touch targets.

## Content and artwork

Edit \_pages/about.html for biography and navigation. The loops share \_data/manuscripts.yml, oldest first. Keep the short question distinct from the formal citation. The current loops assume both entries are selected, under review and posted in 2026. Separate dates, status and selection before extending the collection. Consolidate the legacy publications page and add Markdown project and note routes in phase 3. Research and Notes currently target homepage sections.

Use the supplied robot illustration for inverse control and [the project’s tangent patches](https://dianjin-frederick.github.io/Atlas-DeePC/figures/many_tangents.png) for Atlas-DeePC. Fit covers inside a 3:2 frame without cropping. For future editorial artwork consider matte materials, translucent forms, soft light and warm backgrounds. Keep the subject centered for mobile. Use optimized images with explicit dimensions and empty alt text for decoration. Caption actual scientific figures separately. Preserve the original portrait and CV.

## Development and release

For a homepage-only preview with Ruby, Liquid 4 and Python 3, run:

    ruby bin/preview-home.rb
    python3 -m http.server 4173 --bind 127.0.0.1 --directory _site

Repeat the Ruby command after edits. This writes \_site/index.html and copies the homepage assets. It skips Jekyll plugins and other pages. Never publish this preview output.

For the complete site use Ruby 3.3.x, Bundler and the prerequisites in .github/workflows/deploy.yml. Run bundle install, bundle exec jekyll serve and npm run lint:style-contract. Before release run JEKYLL_ENV=production bundle exec jekyll build and check the generated site after the workflow's PurgeCSS step. Inspect desktop, 390px and 320px layouts, keyboard navigation, PDF and paper links.

Keep changes on redesign until explicit approval. The deployment workflow watches matching pushes to main and master and publishes \_site to GitHub Pages via the deploy action. Pull requests skip its publishing step. Treat merging into main as a release.
