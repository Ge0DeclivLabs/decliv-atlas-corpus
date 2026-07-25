# Decliv Atlas Paper Bundle

This directory contains the canonical paper source, generated reading formats,
frozen tables, reproducible reports, related-work notes, and figure assets used
to evaluate Decliv Atlas.

The canonical source for the public paper now lives here, not in the engine
repository.

## Figures

- `figures/comparison_front.png`
- `figures/structural_anatomy.png`
- `figures/publication_pipeline.png`
- `figures/comparison_front.svg`
- `figures/structural_anatomy.svg`
- `figures/publication_pipeline.svg`

## Additional notes

- `decliv_atlas_related_work.md` captures the public bibliography framing.
- `decliv_atlas_publication_pack.md` describes the publication-ready state.

## Reproductions

- `decliv_atlas_paper_identical_karate_club.md`
- `decliv_atlas_paper_domain_analog_powergraph_ieee118.md`

## Build manifest

- `paper_build_manifest.json` records the frozen author, project, machine, and artifact hashes once the release is locked.

## Rebuild

From the repository root, run `./scripts/build_paper.sh`. The Markdown source is
canonical; TeX, PDF, DOCX, and plain-text reading formats are generated from it.
