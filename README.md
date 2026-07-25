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

Current release:
Release actual:

- GitHub release: `v0.1.3`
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
- `scripts/`: reproducible paper, release, and validation commands.

The integration binding never changes the identity of a published dataset or
promotes a live engine result into the frozen corpus. See
`integration/engine.connection.json` for the current public API and protocol
versions.
ES. El enlace de integración nunca cambia la identidad de un dataset publicado ni promueve un resultado vivo del motor dentro del corpus congelado. Véase `integration/engine.connection.json` para la API pública y las versiones de protocolo actuales.

## External datasets and runtime demonstrations

Large third-party datasets are not silently copied into this frozen corpus. Complete GridKit Europe and North America topologies are consumed from their published sources by the engine's incremental ingestion boundary and may be persisted as canonical CSR with provenance. Their durable execution artifacts and Graphistry publication metadata belong to the engine/console demonstration flow, not to the paper snapshot.
ES. Los datasets de terceros de gran tamaño no se copian silenciosamente dentro de este corpus congelado. Las topologías completas de GridKit Europa y Norteamérica se consumen desde sus fuentes publicadas mediante la frontera de ingestión incremental del motor y pueden persistirse como CSR canónico con procedencia. Sus artefactos de ejecución durable y los metadatos de publicación en Graphistry pertenecen al flujo de demostración del motor/consola, no al snapshot del paper.

LANL's multi-source cyber-security events are an intended temporal-workload evaluation source. They are not bundled here and no completed LANL result is claimed. Any future frozen derivative must include an explicit source manifest, license and attribution review, transformation provenance, checksums and a release-specific dataset identity before it can enter this repository.
ES. Los eventos multi-source de ciberseguridad de LANL son una fuente prevista para evaluar cargas temporales. No están empaquetados aquí y no se reclama ningún resultado LANL completo. Cualquier derivado congelado futuro debe incluir un manifiesto explícito de fuente, revisión de licencia y atribución, procedencia de transformación, checksums e identidad de dataset específica de la release antes de entrar a este repositorio.

This distinction is deliberate: the corpus preserves immutable public evidence, while the engine owns workload classification and computation and the console owns external visualization transport.
ES. Esta distinción es deliberada: el corpus preserva evidencia pública inmutable, mientras el motor es dueño de la clasificación y el cómputo de cargas y la consola es dueña del transporte de visualización externa.

## Reproducibility

Build the reading formats, rebuild the locked release package, and validate the
repository from its root:

```sh
./scripts/build_paper.sh
./scripts/build_release.sh
./scripts/validate_corpus.sh
```

The release checksum files verify byte integrity. The paper's evidence
semantics separately states which quantities are externally reproduced,
extended, or interpretive; cryptographic integrity is not presented as a
substitute for scientific validation.
