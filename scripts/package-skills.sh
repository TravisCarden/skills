#!/usr/bin/env bash
set -euo pipefail

cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.."
output_root="$PWD/var/skill-zips"
cd skills
shopt -s nullglob
skills=(*/)
if ((${#skills[@]} == 0)); then
  printf 'No skill directories found.\n' >&2
  exit 1
fi

# Untagged local builds can include skills that have not been released yet.
if (( $# )); then
  if (( $# != 1 )) || [[ ! $1 =~ ^v(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)(-alpha\.[1-9][0-9]*)?$ ]]; then
    printf 'Expected vMAJOR.MINOR.PATCH or vMAJOR.MINOR.PATCH-alpha.N\n' >&2
    exit 1
  fi
  release=latest/download
  if [[ $1 == *-alpha.* ]]; then
    release=download/$1
  fi
  base=https://github.com/TravisCarden/skills/releases
  for directory in "${skills[@]}"; do
    readme="${directory}README.md"
    expected="$base/$release/${directory%/}.zip"
    if [[ ! -f $readme ]] || ! awk -v base="]($base/" -v link="]($expected" '
      BEGIN { RS = ")" }
      index($0, base) && /\/(download|latest\/download)\// {
        if (substr($0, index($0, base)) == link) found = 1
        else stale = 1
      }
      END { exit !(found && !stale) }
    ' "$readme"; then
      printf 'Update %s: expected a link to %s\n' "$readme" "$expected" >&2
      exit 1
    fi
  done
fi

mkdir -p "$output_root"
build_dir=$(mktemp -d "$output_root/build.XXXXXX")
trap 'rm -rf -- "$build_dir"' EXIT
staging_dir="$build_dir/.staging"
mkdir "$staging_dir"

for directory in "${skills[@]}"; do
  skill=${directory%/}
  if [[ ! -f $skill/SKILL.md ]]; then
    printf 'Missing skills/%s/SKILL.md\n' "$skill" >&2
    exit 1
  fi
  mkdir "$staging_dir/$skill"
  # Claude rejects this coding-agent field in uploaded skills.
  awk '
    NR == 1 { frontmatter = ($0 ~ /^---\r?$/) }
    NR > 1 && /^---\r?$/ { frontmatter = 0 }
    frontmatter && /^disable-model-invocation:/ { next }
    { print }
  ' "$skill/SKILL.md" > "$staging_dir/$skill/SKILL.md"

  for path in "$skill"/*; do
    case ${path##*/} in SKILL.md|README.md|examples.md) continue ;; esac
    ln -s "$PWD/$path" "$staging_dir/$skill/"
  done
  (cd "$staging_dir" && zip -q -r -D -X "$build_dir/$skill.zip" "$skill" -x '*/.*')
done

rm -r -- "$staging_dir"
if [[ -e $output_root/latest && ! -L $output_root/latest ]]; then
  printf 'Expected a symbolic link at %s/latest\n' "$output_root" >&2
  exit 1
fi
ln -sfn "${build_dir##*/}" "$output_root/latest"

trap - EXIT
printf '%s\n' "$build_dir"
