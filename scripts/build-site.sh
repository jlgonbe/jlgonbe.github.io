#!/bin/sh
# Construye _site/ solo con los ficheros públicos (allowlist). Lo usan pages.yml y el QA local.
# Todo lo que no esté en la lista (AGENTS.md, DECISIONS.md, README.md, scripts/, originals/…)
# no se publica. Las rutas que aún no existen se saltan.
set -eu
cd "$(dirname "$0")/.."

rm -rf _site
mkdir _site
for p in index.html about 404.html robots.txt sitemap.xml site.webmanifest assets; do
  if [ -e "$p" ]; then
    cp -R "$p" _site/
  fi
done
rm -rf _site/assets/images/originals _site/assets/icons/originals
find _site -name .DS_Store -delete
