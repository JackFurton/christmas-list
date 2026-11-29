#!/bin/sh
# page.html is the Claude artifact source (no document skeleton); index.html is the GitHub Pages build.
cd "$(dirname "$0")"
{
  cat <<'HEAD'
<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
<meta name="theme-color" content="#07061a">
<meta name="description" content="Jack's Christmas 2026 list. Open late.">
<meta property="og:title" content="Jack's List">
<meta property="og:description" content="Christmas 2026. Open late. No returns.">
<meta property="og:image" content="https://jackfurton.github.io/christmas-list/preview.png">
<meta property="og:url" content="https://jackfurton.github.io/christmas-list/">
<meta name="twitter:card" content="summary_large_image">
<link rel="icon" href="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100'><text y='.9em' font-size='90'>🎁</text></svg>">
HEAD
  cat page.html
} > index.html
