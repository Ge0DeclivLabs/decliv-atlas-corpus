# Decliv Atlas Corpus

Root folder for the public Decliv Atlas corpus.
Carpeta raíz del corpus público de Decliv Atlas.

License: Creative Commons Attribution 4.0 International (CC BY 4.0).
Licencia: Creative Commons Attribution 4.0 International (CC BY 4.0).

This repository contains the frozen public materials used for the release
pipeline:
Este repositorio contiene los materiales públicos congelados usados para la
publicación:

- paper bundle and figures
- frozen datasets used by the paper
- reproduction and comparison reports
- release manifests and SHA256 checksums
- Zenodo-ready metadata

Current public release:
Release pública actual:

- GitHub release: `v0.1.1`
- Zenodo package: `release/zenodo_v1/`

Citation metadata:
Metadatos de citación:

- `CITATION.cff`
- `.zenodo.json`

Checksums:
Sumas de verificación:

- `release/decliv_atlas_zenodo_v1.SHA256SUMS`
- `release/zenodo_v1/SHA256SUMS`

Releases are frozen snapshots. The repo is the public corpus, not the
execution engine.
Las releases son instantáneas congeladas. Este repo es el corpus público, no
el motor de ejecución.

## Layout

- `paper/`: paper bundle, figures, reproducibility notes, and release packaging.
- `datasets/`: frozen public dataset exports used by the paper.
- `results/`: summary tables, manifests, reports, and frozen outputs.
- `release/`: frozen release packages and checksums for Zenodo/GitHub archiving.
- `integration/`: non-release bindings from immutable graph inputs to the current engine API.

The integration binding never changes the identity of a published dataset or
promotes a live engine result into the frozen corpus. See
`integration/engine.connection.json` for the current public API and protocol
versions.
