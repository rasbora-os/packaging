#!/usr/bin/env bash
# Writes the front page of rasbora.rootxploit.io.vn from the ISOs of the
# newest nightly release and uploads it, with the R2 credentials and the
# GitHub token of the environment.
#
#   web/publish.sh BUCKET
set -Eeuo pipefail

BUCKET="$1"
REPOSITORY="${GITHUB_REPOSITORY:-rasbora-os/packaging}"

s3() { aws s3 --endpoint-url "https://$R2_ACCOUNT_ID.r2.cloudflarestorage.com" "$@"; }

isos=()
tag="$(gh release list --repo "$REPOSITORY" --limit 100 --json tagName -q '.[].tagName' \
  | grep '^nightly-' | sort -r | head -n 1)" || true
if [[ -n "$tag" ]]; then
  base="https://github.com/$REPOSITORY/releases/download/$tag"
  while read -r name size built; do
    name="${name%.iso}"
    isos+=("${name##*-}" "$name" "$size" "$built" "$base")
  done < <(gh release view "$tag" --repo "$REPOSITORY" --json assets \
    -q '.assets[] | select(.name | endswith(".iso")) | "\(.name) \(.size) \(.createdAt)"' | sort)
fi

"$(dirname "$0")/index.sh" "${isos[@]}" > index.html
s3 cp index.html "s3://$BUCKET/index.html"
s3 cp index.html "s3://$BUCKET/debian/index.html"
web="$(dirname "$0")"
s3 cp "$web/favicon.svg" "s3://$BUCKET/favicon.svg" --content-type image/svg+xml
s3 cp "$web/style.css" "s3://$BUCKET/style.css" --content-type text/css
s3 cp "$web/site.js" "s3://$BUCKET/site.js" --content-type text/javascript
s3 sync "$web/images" "s3://$BUCKET/images" --content-type image/png --delete
