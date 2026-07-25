#!/usr/bin/env bash
set -euo pipefail

script_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
repo_root=$(cd -- "$script_dir/.." && pwd)
release_root="$repo_root/release/zenodo_v1"
build_dir=$(mktemp -d)
trap 'rm -r -- "$build_dir"' EXIT
archive_epoch=${SOURCE_DATE_EPOCH:-1784937600}

test -d "$release_root"
test "$release_root" = "$repo_root/release/zenodo_v1"

rsync -a --delete --exclude 'gridkit_geometric_evidence/' \
  "$repo_root/paper/" "$release_root/paper/"
rsync -a --delete "$repo_root/datasets/" "$release_root/datasets/"
rsync -a --delete "$repo_root/results/" "$release_root/results/"
install -m 0644 "$repo_root/CITATION.cff" "$release_root/metadata/CITATION.cff"

entries="$build_dir/artifacts.jsonl"
while IFS= read -r -d '' artifact; do
  relative=${artifact#"$release_root/"}
  case "$relative" in
    SHA256SUMS|metadata/PACKAGE_MANIFEST.json) continue ;;
  esac
  digest=$(sha256sum "$artifact" | cut -d' ' -f1)
  jq -cn --arg path "$relative" --arg sha256 "$digest" \
    '{path: $path, sha256: $sha256}' >> "$entries"
done < <(find "$release_root" -type f -print0 | sort -z)

jq -s '{
  schema_version: "decliv.release-package-manifest.v2",
  project: "Decliv Atlas",
  release: "v0.1.3",
  author: "Diego Armando Alfaro Reséndiz",
  freeze_status: "locked",
  artifacts: .
}' "$entries" > "$build_dir/PACKAGE_MANIFEST.json"
install -m 0644 "$build_dir/PACKAGE_MANIFEST.json" \
  "$release_root/metadata/PACKAGE_MANIFEST.json"

(
  cd "$release_root"
  find . -type f ! -name SHA256SUMS -print0 | sort -z \
    | xargs -0 sha256sum | sed 's|  ./|  |' > "$build_dir/SHA256SUMS"
)
install -m 0644 "$build_dir/SHA256SUMS" "$release_root/SHA256SUMS"

find "$release_root" -type f -exec touch -d "@$archive_epoch" {} +
tar --sort=name --mtime="@$archive_epoch" --owner=0 --group=0 --numeric-owner \
  -czf "$build_dir/decliv_atlas_zenodo_v1.tar.gz" -C "$repo_root/release" zenodo_v1
(
  cd "$repo_root/release"
  find zenodo_v1 -type f -print | sort | zip -X -q "$build_dir/decliv_atlas_zenodo_v1.zip" -@
)
install -m 0644 "$build_dir/decliv_atlas_zenodo_v1.tar.gz" \
  "$repo_root/release/decliv_atlas_zenodo_v1.tar.gz"
install -m 0644 "$build_dir/decliv_atlas_zenodo_v1.zip" \
  "$repo_root/release/decliv_atlas_zenodo_v1.zip"
(
  cd "$repo_root/release"
  sha256sum decliv_atlas_zenodo_v1.tar.gz decliv_atlas_zenodo_v1.zip \
    zenodo_v1/SHA256SUMS zenodo_v1/metadata/PACKAGE_MANIFEST.json \
    > decliv_atlas_zenodo_v1.SHA256SUMS
)

printf 'Built canonical Zenodo-ready package and release archives.\n'
