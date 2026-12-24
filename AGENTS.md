# AGENTS.md

## Build & Preview
```bash
bundle install
bundle exec jekyll serve   # Local dev server at http://localhost:4000
bundle exec jekyll build   # Build to _site/
```
No tests or linting configured.

## Stack
- **Jekyll 4** static site generator with Kramdown markdown, built and deployed to GitHub Pages by `.github/workflows/pages.yml`
- **Pretendard** font (Korean), **Font Awesome 6** icons
- Plain CSS (no preprocessor), CSS variables in `:root`

## Code Style
- **HTML**: 2-space indent, attributes on new lines for readability
- **CSS**: kebab-case classes (`.btn-github`), use CSS variables (`var(--accent)`)
- **Markdown**: Front matter required (`layout`, `title`), embed HTML for complex layouts
- **Links**: External links need `target="_blank" rel="noopener noreferrer"`
- **Icons**: Use `aria-hidden="true"` on decorative icons, `aria-label` on icon-only buttons
- **Email obfuscation**: Use JS string concatenation to prevent scraping

## Structure
- `_layouts/default.html` - Base template with meta tags, analytics
- `_includes/header.html`, `footer.html` - Site chrome
- `css/style.css` - All styles, mobile breakpoint at 768px; the header also adapts at 1024px and 560px
- Content pages: `index.md`, `faq.md`, `compatibility.md` are front matter wrappers; page bodies live in `_includes/`
- `_data/apps.yml` - Compatible apps; `_plugins/app_pages.rb` creates one Korean-only page per entry under `/apps/` (layout `_layouts/app.html`, screenshots in `images/apps/`) and `_includes/compatibility.html` lists them
- `en/` - English wrappers of the same pages; page language comes from `defaults` in `_config.yml`
- `_data/translations.yml` - All visible text per language, read as `site.data.translations[page.lang]`
