# WIE — GitHub Pages

This repository is set up to publish the WIE site on GitHub Pages using Jekyll.

Translations live in `_data/translations.yml`. Korean pages are served from the
site root and English pages from `/en/`; both are rendered statically from the
shared page bodies in `_includes/`. Add matching translation keys for both
languages when adding visible text, and add a wrapper page under `en/` for
every new page.
