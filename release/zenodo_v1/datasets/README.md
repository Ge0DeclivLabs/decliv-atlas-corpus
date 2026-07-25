# Frozen dataset exports

This directory contains the graph inputs frozen for the first Decliv Atlas
paper. Each external graph is accompanied by a local provenance manifest. The
repository's CC BY 4.0 license covers the Decliv Atlas corpus material; upstream
attribution and source licenses remain attached to third-party datasets.

## External datasets

- `karate_club/graph.json`: the 34-node, 77-edge Zachary karate-club benchmark.
- `powergraph_ieee118/operational_topology_graph.json`: an undirected topology
  projection derived from PowerGraph version 5.

These inputs are publication snapshots. Runtime outputs must be written outside
`datasets/`, `paper/`, `results/`, and `release/`.
