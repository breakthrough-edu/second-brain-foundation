#!/usr/bin/env bash
# lay.sh: lay the second brain foundation into a vault folder.
#
#   SB_YOUR_NAME='Mei' SB_BUSINESS='Aroma-Coffee' SB_BUSINESS_NAME='Aroma Coffee & Co.' \
#   SB_BUSINESS_TAG='aroma-coffee' bash lay.sh "/path/to/vault"
#
# What it does, in order, and nothing else:
#   1. copies skeleton/ into a private staging folder,
#   2. fills the placeholders in the files skeleton-fill.txt lists (99_Meta/Templates/ is never touched),
#   3. renames every path carrying {{BUSINESS}},
#   4. copies the staged tree into the vault WITHOUT overwriting anything already there,
#   5. checks what landed and writes the results under "## Wiring check" in 99_Meta/bootstrap-progress.md.
# It never deletes or overwrites a file that existed before it ran. Needs bash, perl, find, cp (macOS, Linux, Git Bash).

set -u
SKILL="$(cd "$(dirname "$0")" && pwd)"
VAULT="${1:-}"

die() { echo "STOP: $*" >&2; exit 2; }

[ -n "$VAULT" ] || die "no vault path given"
for v in SB_YOUR_NAME SB_BUSINESS SB_BUSINESS_NAME SB_BUSINESS_TAG; do
  [ -n "${!v:-}" ] || die "$v is empty"
done
printf '%s' "$SB_BUSINESS" | grep -Eq '^[A-Za-z0-9]+(-[A-Za-z0-9]+)*$' || die "SB_BUSINESS must be English letters, digits and single hyphens (got: $SB_BUSINESS)"
printf '%s' "$SB_BUSINESS_TAG" | grep -Eq '^[a-z0-9]+(-[a-z0-9]+)*$' || die "SB_BUSINESS_TAG must be kebab-case (got: $SB_BUSINESS_TAG)"
for v in SB_YOUR_NAME SB_BUSINESS_NAME; do
  val="${!v}"
  case "$val" in *'"'*|*': '*|*' #'*|*$'\n'*) die "$v cannot hold a double quote, a colon followed by a space, a ' #', or a line break (it goes into note headers); use a plain form of it" ;; esac
  case "$val" in [\[\{\&\*\!\|\>\'\%\@\`\#\-\?\,]*) die "$v cannot start with a symbol (it goes into note headers); use a plain form of it" ;; esac
done
command -v perl >/dev/null 2>&1 || die "perl is not available on this machine"

mkdir -p "$VAULT" || die "cannot create $VAULT"
VAULT="$(cd "$VAULT" && pwd)"
[ -e "$VAULT/04_${SB_BUSINESS}-Business-Wing" ] && die "04_${SB_BUSINESS}-Business-Wing already exists in this vault; nothing was changed"

export SB_YOUR_NAME SB_BUSINESS SB_BUSINESS_NAME SB_BUSINESS_TAG
export SB_DATE="$(date +%Y-%m-%d)"
export SB_VAULT_PATH="$VAULT"
export SB_SLUG="$(printf '%s' "$SB_YOUR_NAME" | tr '[:upper:]' '[:lower:]' | sed -E 's/[^a-z0-9]+/-/g; s/^-+//; s/-+$//')"
[ -n "$SB_SLUG" ] || SB_SLUG="owner"

STAGE="$(mktemp -d "${TMPDIR:-/tmp}/sb-foundation.XXXXXX")" || die "cannot make a staging folder"
trap 'rm -rf "$STAGE"' EXIT
cp -R "$SKILL/skeleton/." "$STAGE/" || die "copy into staging failed"
while IFS= read -r d; do [ -n "$d" ] && mkdir -p "$STAGE/$d"; done < "$SKILL/skeleton-dirs.txt"

# 2. fill placeholders (values come from the environment, so & / quotes land literally)
filled=0
while IFS= read -r f; do
  [ -n "$f" ] || continue
  [ -f "$STAGE/$f" ] || die "skeleton-fill.txt names a missing file: $f"
  perl -pi -e '
    s/\{\{YOUR_NAME\}\}/$ENV{SB_YOUR_NAME}/g;
    s/\{\{BUSINESS_NAME\}\}/$ENV{SB_BUSINESS_NAME}/g;
    s/\{\{BUSINESS_TAG\}\}/$ENV{SB_BUSINESS_TAG}/g;
    s/\{\{BUSINESS\}\}/$ENV{SB_BUSINESS}/g;
    s/\{\{SLUG\}\}/$ENV{SB_SLUG}/g;
    s/\{\{DATE\}\}/$ENV{SB_DATE}/g;
    s/\{\{VAULT_PATH\}\}/$ENV{SB_VAULT_PATH}/g;
  ' "$STAGE/$f" || die "filling $f failed"
  filled=$((filled + 1))
done < "$SKILL/skeleton-fill.txt"

# 3. rename paths, deepest first
find "$STAGE" -depth -name '*{{BUSINESS}}*' | while IFS= read -r p; do
  base="$(basename "$p")"
  mv "$p" "$(dirname "$p")/${base//\{\{BUSINESS\}\}/$SB_BUSINESS}" || exit 1
done || die "renaming failed"

# 4. copy into the vault, never overwriting
skipped=0
expected_files=0
while IFS= read -r rel; do
  expected_files=$((expected_files + 1))
  if [ -e "$VAULT/$rel" ]; then
    skipped=$((skipped + 1)); echo "skipped (already there): $rel"
  else
    mkdir -p "$VAULT/$(dirname "$rel")" && cp "$STAGE/$rel" "$VAULT/$rel" || die "copy failed: $rel"
  fi
done < <(cd "$STAGE" && find . -type f | sed 's|^\./||' | sort)
expected_dirs=0
while IFS= read -r rel; do
  expected_dirs=$((expected_dirs + 1)); mkdir -p "$VAULT/$rel"
done < <(cd "$STAGE" && find . -mindepth 1 -type d | sed 's|^\./||' | sort)

# 5. check what landed
present_files=0; present_dirs=0; left=0
while IFS= read -r rel; do
  [ -f "$VAULT/$rel" ] && present_files=$((present_files + 1))
  case "$rel" in 99_Meta/Templates/*) ;; *.md)
    if [ -f "$VAULT/$rel" ]; then
      n="$(grep -o '{{' "$VAULT/$rel" | wc -l | tr -d ' ')"; left=$((left + n))
    fi ;;
  esac
done < <(cd "$STAGE" && find . -type f | sed 's|^\./||')
while IFS= read -r rel; do
  [ -d "$VAULT/$rel" ] && present_dirs=$((present_dirs + 1))
done < <(cd "$STAGE" && find . -mindepth 1 -type d | sed 's|^\./||')

verdict() { [ "$1" = "$2" ] && echo pass || echo FAIL; }
LINES="- placeholders-filled: $( [ "$left" -eq 0 ] && echo pass || echo FAIL ) ($left placeholders left outside 99_Meta/Templates/, in $filled filled files)
- files-in-place: $(verdict "$present_files" "$expected_files") ($present_files of $expected_files files, $present_dirs of $expected_dirs folders; $skipped already there and left alone)
- report-then-hand-over: done ($expected_dirs folders, $expected_files files laid)"

BP="$VAULT/99_Meta/bootstrap-progress.md"
export SB_LINES="$LINES"
if grep -q '^second-brain-foundation, templates from' "$BP" 2>/dev/null && grep -q '^## Wiring check' "$BP"; then
  perl -0pi -e 's/(^## Wiring check\n)/$1 . $ENV{SB_LINES} . "\n"/me' "$BP"
fi

echo "$LINES"
echo "FOLDERS=$expected_dirs FILES=$expected_files SKIPPED=$skipped LEFT=$left"
[ "$left" -eq 0 ] && [ "$present_files" -eq "$expected_files" ] || exit 1
exit 0
