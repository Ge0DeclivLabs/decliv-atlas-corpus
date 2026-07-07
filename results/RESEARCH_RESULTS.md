# Research Results

Decliv Atlas public research outputs are now documented with concrete summaries, frozen tables, and figure assets.

## What is published

- comparison tables derived from the frozen paper corpus;
- extended battery summaries over the same benchmark cases;
- structural anatomy over nontrivial graphs;
- figure assets in `docs/paper/figures/`;
- a stable related-work note in `docs/paper/decliv_atlas_related_work.md`.

## What the corpus shows

- The comparable front remains aligned on the reference cases where comparison is possible.
- The extended battery adds additional structure without breaking the original corpus.
- Dense graphs, bridge graphs, and domain-analog graphs separate cleanly in the joint reading of Ricci, Forman, spectral gap, motifs, and block structure.

## Key public cases

| Case | Type | Ricci mean | Forman mean | Notable structural signal |
| --- | --- | ---: | ---: | --- |
| `triangle_summary_exact` | theoretical | `0.75` | `0.0` | `1` triangle, `0` bridges |
| `bridge_graph_medium` | theoretical | `0.142857142857` | `0.285714285714` | `7` bridges, `6` articulations |
| `dense_cluster_summary` | theoretical | `0.477083333333` | `-4.166666666667` | `9` triangles, `16` 4-cycles |
| `karate_club_graph` | identical reference | `0.07215007215` | `-11.272727272727` | `44` triangles, `2` bridges |
| `powergraph_ieee118` | domain analog | `-0.064237501854` | `-4.588785046729` | `51` triangles, `5` bridges |

## Editorial note

The public site now carries the paper bundle, the exported datasets, and the figure assets needed for a formal technical review.
