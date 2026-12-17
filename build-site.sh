#!/usr/bin/env bash
# Simulate the GitHub Pages publishing steps of the workflow, locally:
#   1. Jekyll renders the site (README as HTML) into _site
#   2. the raw Markdown of the agent skills is copied over it
#   3. .nojekyll tells GitHub Pages not to run Jekyll again
set -euo pipefail

cd "$(dirname "$0")"

rm -rf _site
bundle exec jekyll build

# The skills must be served as raw Markdown, front matter included, because
# that is what an agent reads. Jekyll would render them as HTML pages.
if [ -d skills ]; then
    find skills -name '*.md' -print0 | while IFS= read -r -d '' file; do
        mkdir -p "_site/$(dirname "$file")"
        cp "$file" "_site/$file"
    done
fi

touch _site/.nojekyll
