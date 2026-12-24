# WIE — GitHub Pages

This repository publishes the WIE site on GitHub Pages. A GitHub Actions workflow
builds it with Jekyll on every push to `main`.

Translations live in `_data/translations.yml`. Korean pages are served from the
site root and English pages from `/en/`; both are rendered statically from the
shared page bodies in `_includes/`. Add matching translation keys for both
languages when adding visible text, and add a wrapper page under `en/` for
every new page.

Compatible apps are listed in `_data/apps.yml`. Each entry appears in the
compatibility list and gets its own page under `/apps/`.
