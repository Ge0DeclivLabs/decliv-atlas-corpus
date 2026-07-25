#!/usr/bin/env bash
set -euo pipefail

script_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
repo_root=$(cd -- "$script_dir/.." && pwd)
cd "$repo_root"

git diff --check

while IFS= read -r -d '' json_file; do
  jq empty "$json_file"
done < <(find . -path ./.git -prune -o -type f -name '*.json' -print0)

broken_links=$(perl -MFile::Find -MFile::Spec -e '
find({no_chdir => 1, wanted => sub {
  return if $File::Find::name =~ m{^\./\.git(?:/|$)};
  return unless -f $_ && /[.]md$/;
  my $file = $File::Find::name;
  open my $fh, "<", $file or die $!;
  my $n = 0;
  while (my $line = <$fh>) {
    $n++;
    while ($line =~ m{\[[^\]]*\]\(([^)]+)\)}g) {
      my $target = $1;
      next if $target =~ m{^(?:https?://|mailto:|#)};
      (my $path = $target) =~ s/#.*$//;
      my ($vol, $dirs) = File::Spec->splitpath($file);
      my $full = File::Spec->rel2abs($path, $dirs);
      print "$file:$n: $target\n" unless -e $full;
    }
  }
  close $fh;
}}, ".");
')
if [[ -n "$broken_links" ]]; then
  printf 'Broken local Markdown links:\n%s\n' "$broken_links" >&2
  exit 1
fi

while IFS=$'\t' read -r artifact expected; do
  test -f "$artifact"
  actual=$(sha256sum "$artifact" | cut -d' ' -f1)
  test "$actual" = "$expected"
done < <(jq -r '.artifacts[] | [.path, .sha256] | @tsv' paper/paper_build_manifest.json)

for manifest in \
  datasets/paper_dataset_export/external/karate_club/manifest.json \
  datasets/paper_dataset_export/external/powergraph_ieee118/manifest.json; do
  graph=$(dirname "$manifest")/$(jq -r '.representation.path' "$manifest")
  expected=$(jq -r '.sha256' "$manifest")
  actual=$(sha256sum "$graph" | cut -d' ' -f1)
  test -n "$expected"
  test "$expected" = "$actual"
done

! rg -n '"freeze_status"\s*:\s*"pending"|"sha256"\s*:\s*null' \
  paper results release/zenodo_v1 --glob '*.json'

(
  cd release/zenodo_v1
  sha256sum -c SHA256SUMS
)
(
  cd release
  sha256sum -c decliv_atlas_zenodo_v1.SHA256SUMS
)
unzip -tq release/decliv_atlas_zenodo_v1.zip
tar -tzf release/decliv_atlas_zenodo_v1.tar.gz >/dev/null

pdfinfo paper/decliv_atlas_paper_manuscript.pdf | rg -q '^Title:\s+Decliv Atlas:'
pdfinfo paper/decliv_atlas_paper_manuscript.pdf | rg -q '^Author:\s+Diego Armando Alfaro Reséndiz'

if git grep -I -l -E '(gh[pousr]_[A-Za-z0-9]{20,}|github_pat_[A-Za-z0-9_]{20,}|AKIA[0-9A-Z]{16}|-----BEGIN (RSA |EC |OPENSSH )?PRIVATE KEY-----)' -- . ':!scripts/validate_corpus.sh' | rg .; then
  printf 'Potential credential material found in tracked files.\n' >&2
  exit 1
fi

printf 'Corpus validation passed.\n'
