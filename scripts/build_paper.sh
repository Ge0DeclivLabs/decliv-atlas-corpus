#!/usr/bin/env bash
set -euo pipefail

script_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
repo_root=$(cd -- "$script_dir/.." && pwd)
source_md="$repo_root/paper/decliv_atlas_paper_draft.md"
filter="$repo_root/scripts/landscape_tables.lua"
build_dir=$(mktemp -d)
trap 'rm -r -- "$build_dir"' EXIT

export SOURCE_DATE_EPOCH=${SOURCE_DATE_EPOCH:-1784937600}

pandoc "$source_md" --standalone --lua-filter "$filter" \
  -o "$build_dir/decliv_atlas_paper_manuscript.tex"
pandoc "$source_md" --standalone --lua-filter "$filter" \
  --pdf-engine=tectonic -o "$build_dir/decliv_atlas_paper_manuscript.pdf"
pandoc "$source_md" --standalone \
  -o "$build_dir/decliv_atlas_paper_draft.docx"
pandoc "$source_md" --to=plain \
  -o "$build_dir/decliv_atlas_paper_text_only.txt"

install -m 0644 "$build_dir/decliv_atlas_paper_manuscript.tex" \
  "$repo_root/paper/decliv_atlas_paper_manuscript.tex"
install -m 0644 "$build_dir/decliv_atlas_paper_manuscript.pdf" \
  "$repo_root/paper/decliv_atlas_paper_manuscript.pdf"
install -m 0644 "$build_dir/decliv_atlas_paper_draft.docx" \
  "$repo_root/paper/decliv_atlas_paper_draft.docx"
install -m 0644 "$build_dir/decliv_atlas_paper_text_only.txt" \
  "$repo_root/paper/decliv_atlas_paper_text_only.txt"

artifacts=(
  paper/decliv_atlas_paper_draft.md
  paper/decliv_atlas_paper_manuscript.tex
  paper/decliv_atlas_paper_manuscript.pdf
  paper/decliv_atlas_paper_draft.docx
  paper/figures/comparison_front.png
  paper/figures/structural_anatomy.png
  paper/figures/publication_pipeline.png
)
entries="$build_dir/artifacts.jsonl"
for artifact in "${artifacts[@]}"; do
  digest=$(sha256sum "$repo_root/$artifact" | cut -d' ' -f1)
  jq -cn --arg path "$artifact" --arg sha256 "$digest" \
    '{path: $path, sha256: $sha256}' >> "$entries"
done

jq -s '{
  schema_version: "decliv.paper-build-manifest.v2",
  project: "Decliv Atlas",
  paper_title: "Decliv Atlas: Curvature Benchmark Reproduction and Extended Structural Geometry on Graphs",
  author: "Diego Armando Alfaro Reséndiz",
  release: "v0.1.3",
  build_date_utc: "2026-07-25",
  source_date_epoch: 1784937600,
  freeze_status: "locked",
  note: "Repository-relative paths and SHA-256 hashes identify the canonical source and generated reading formats.",
  artifacts: .
}' "$entries" > "$build_dir/paper_build_manifest.json"

install -m 0644 "$build_dir/paper_build_manifest.json" \
  "$repo_root/paper/paper_build_manifest.json"
install -m 0644 "$build_dir/paper_build_manifest.json" \
  "$repo_root/results/paper_build_manifest.json"

touch -d "@$SOURCE_DATE_EPOCH" \
  "$repo_root/paper/decliv_atlas_paper_manuscript.tex" \
  "$repo_root/paper/decliv_atlas_paper_manuscript.pdf" \
  "$repo_root/paper/decliv_atlas_paper_draft.docx" \
  "$repo_root/paper/decliv_atlas_paper_text_only.txt" \
  "$repo_root/paper/paper_build_manifest.json" \
  "$repo_root/results/paper_build_manifest.json"

printf 'Built paper reading formats and manifest.\n'
