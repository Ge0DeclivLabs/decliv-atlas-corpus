# Engine binding

This directory declares how frozen corpus inputs bind to the current Decliv
Atlas public API. It does not turn the corpus into a service and does not make
runtime outputs part of a published release.

The graph files listed in `engine.connection.json` already match the engine's
`GeometryGraph` wire type. From a sibling console checkout they can be executed
without copying or rewriting the source dataset:

```sh
cd ../decliv-atlas-console
cargo run -p decliv-console -- run-graph \
  ../decliv-atlas-corpus/datasets/paper_dataset_export/external/karate_club/graph.json
```

Set `DECLIV_ATLAS_SERVICE_URL` and `DECLIV_ATLAS_API_KEY` in the environment.
Store generated responses outside `release/`, `paper/`, `results/`, and
`datasets/`; those paths retain their frozen publication meaning.
