# Decliv Atlas Zenodo Release v1

## ES. Qué contiene este paquete

Este paquete reúne una versión única, limpia y publicable del material académico asociado al corpus de resultados geométricos presentado para Decliv Atlas.

El objetivo de esta release no es distribuir la implementación completa del sistema, sino fijar de forma trazable:

- el paper en sus formatos de lectura principales,
- el suplemento mínimo de tablas y referencias,
- los artefactos congelados que sostienen los resultados reportados.

Decliv Atlas debe entenderse aquí como el marco computacional propio con el que se obtuvo y organizó el corpus. En esta etapa, la apertura pública recae sobre los resultados, los artefactos documentales y los formatos de lectura asociados al análisis; no sobre la implementación íntegra del sistema.

## EN. What this package contains

This package gathers a single, clean, publication-ready version of the academic material associated with the geometric-results corpus prepared with Decliv Atlas.

The purpose of this release is not to distribute the full implementation of the system, but to fix in a traceable way:

- the paper in its main reading formats,
- the minimal supplement of tables and references,
- the frozen artifacts that support the reported results.

Decliv Atlas should be understood here as the in-house computational framework used to produce and organize the corpus. At this stage, public release is focused on results, documentary artifacts, and reading-facing analysis materials, rather than on the full system implementation.

## Package structure

### `paper/`

- `decliv-atlas_paper_manuscript.pdf`
- `decliv-atlas_paper_draft.docx`
- `decliv-atlas_paper_draft.md`
- `decliv-atlas_paper_manuscript.tex`

### `supplement/`

- `paper_extended_battery_tables.md`
- `decliv-atlas_paper_references.bib`
- `decliv-atlas_paper_working_bibliography.md`
- `graphricci_reference.md`

### `artifacts/`

- `paper_extended_battery.json`
- `paper_extended_battery_summary.csv`
- `paper_extended_battery_reference.csv`
- `graphricci_reference.json`
- `powergraph_ieee118_manifest.json`

### `metadata/`

- `CITATION.cff`
- `RELEASE_SCOPE.md`

## Recommended public-facing description

### ES

Corpus reproducible de contraste y extensión geométrica sobre grafos no triviales, acompañado por paper, suplemento y artefactos congelados de validación.

### EN

Reproducible corpus for graph-curvature comparison and geometric extension on nontrivial graphs, accompanied by paper, supplement, and frozen validation artifacts.

## Suggested citation

Use the citation record in `metadata/CITATION.cff`.

## Author

Diego Armando Alfaro Reséndiz
