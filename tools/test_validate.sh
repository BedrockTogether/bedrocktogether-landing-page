#!/usr/bin/env bash
# Negative tests for tools/validate_site.rb. Usage: tools/test_validate.sh <built _site dir>
# Copies the data and the built site to a temp dir, injects broken records, and asserts
# the validator fails (and passes on a clean synthetic draft).
set -u
SITE="${1:?usage: test_validate.sh <built _site dir>}"
HERE="$(cd "$(dirname "$0")" && pwd)"
REPO="$(dirname "$HERE")"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
fails=0

run() { ruby "$HERE/validate_site.rb" "$@" >/dev/null 2>&1; }
expect_fail() { if run "${@:2}"; then echo "FAIL (validator accepted): $1"; fails=$((fails+1)); else echo "ok (rejected): $1"; fi; }
expect_pass() { if run "${@:2}"; then echo "ok (accepted): $1"; else echo "FAIL (validator rejected): $1"; fails=$((fails+1)); fi; }

expect_pass "baseline data" "$SITE"

# port out of range
sed 's/bedrock_port: 19132/bedrock_port: 70000/' "$REPO/_data/servers.yml" > "$TMP/port.yml"
expect_fail "port 70000" "$SITE" --data "$TMP/port.yml"

# missing source_url on a published record
grep -v 'source_url: https://opblocks.com' "$REPO/_data/servers.yml" > "$TMP/nosrc.yml"
expect_fail "missing source_url" "$SITE" --data "$TMP/nosrc.yml"

# hostname with a scheme
sed 's#bedrock_address: bedrock.opblocks.com#bedrock_address: https://bedrock.opblocks.com/x#' "$REPO/_data/servers.yml" > "$TMP/host.yml"
expect_fail "address with scheme and path" "$SITE" --data "$TMP/host.yml"

# duplicate slug
{ cat "$REPO/_data/servers.yml"; printf -- '\n- slug: opblocks\n  name: Dup\n  kind: host\n  published: false\n'; } > "$TMP/dup.yml"
expect_fail "duplicate slug" "$SITE" --data "$TMP/dup.yml"

# published record without a page file
{ cat "$REPO/_data/servers.yml"; cat <<'Y'

- slug: no-page-yet
  name: No Page
  kind: server
  published: true
  summary: x
  operator_url: https://example.com/
  source_url: https://example.com/
  source_quote: x
  checked: 2026-12-14
  bedrock_address: example.com
  bedrock_port: 19132
  consoles: [xbox]
Y
} > "$TMP/nopage.yml"
expect_fail "published record without page file" "$SITE" --data "$TMP/nopage.yml"

# synthetic draft: clean (no output) passes, leaked output fails
{ cat "$REPO/_data/servers.yml"; cat <<'Y'

- slug: synthetic-draft
  name: Synthetic Draft
  kind: server
  published: false
  summary: x
  operator_url: https://example.com/
  source_url: https://example.com/
  source_quote: x
  checked: 2026-12-14
  bedrock_address: null
  bedrock_port: null
  consoles: []
Y
} > "$TMP/draft.yml"
expect_pass "synthetic draft with no output" "$SITE" --data "$TMP/draft.yml"
cp -R "$SITE" "$TMP/leaky"
mkdir -p "$TMP/leaky/servers/synthetic-draft"
echo '<html><h1>x</h1></html>' > "$TMP/leaky/servers/synthetic-draft/index.html"
expect_fail "synthetic draft leaked into the built site" "$TMP/leaky" --data "$TMP/draft.yml"
cp -R "$SITE" "$TMP/linked"
sed -i.bak 's#</body>#<a href="/servers/synthetic-draft/">x</a></body>#' "$TMP/linked/faq/index.html"
expect_fail "synthetic draft linked" "$TMP/linked" --data "$TMP/draft.yml"
cp -R "$SITE" "$TMP/inmap"
sed -i.bak 's#</urlset>#<url><loc>https://bedrocktogether.net/servers/synthetic-draft/</loc></url></urlset>#' "$TMP/inmap/sitemap.xml"
expect_fail "synthetic draft in sitemap" "$TMP/inmap" --data "$TMP/draft.yml"

# broken fragment link
cp -R "$SITE" "$TMP/frag"
sed -i.bak 's#</body>#<a href="/troubleshooting/\#nope">x</a></body>#' "$TMP/frag/faq/index.html"
expect_fail "broken #fragment" "$TMP/frag"

# published server missing from the /guides/ table
cp -R "$SITE" "$TMP/norow"
sed -i.bak 's#>OPBlocks</a></th>#>Renamed</a></th>#' "$TMP/norow/guides/index.html"
expect_fail "published server missing from /guides/ table" "$TMP/norow"

# share links: a host cannot have one
awk '/slug: aternos/{print; print "  join_link: true"; next}1' "$REPO/_data/servers.yml" > "$TMP/hostjoin.yml"
expect_fail "join_link on a host record" "$SITE" --data "$TMP/hostjoin.yml"

# withdrawn link still built (record no longer has join_link)
awk '/slug: donutsmp/{d=1} d&&/join_link: true/{d=0; next}1' "$REPO/_data/servers.yml" > "$TMP/withdrawn.yml"
expect_fail "withdrawn share link still built" "$SITE" --data "$TMP/withdrawn.yml"

# share link in the sitemap
cp -R "$SITE" "$TMP/joinmap"
sed -i.bak 's#</urlset>#<url><loc>https://bedrocktogether.net/join/donutsmp/</loc></url></urlset>#' "$TMP/joinmap/sitemap.xml"
expect_fail "share link in sitemap" "$TMP/joinmap"

# app registry disagrees with the data
cp -R "$SITE" "$TMP/api"
sed -i.bak 's/"port": 19132/"port": 19133/' "$TMP/api/api/servers.json"
expect_fail "api/servers.json port drift" "$TMP/api"

# join page lost noindex
cp -R "$SITE" "$TMP/index"
sed -i.bak 's#<meta name="robots" content="noindex">##' "$TMP/index/join/opblocks/index.html"
expect_fail "join page without noindex" "$TMP/index"

if [ "$fails" -eq 0 ]; then echo "all negative tests passed"; else echo "$fails test(s) failed"; exit 1; fi
