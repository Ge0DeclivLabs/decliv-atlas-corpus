# Paper Extended Battery Tables / Tablas de corpus extendido del paper

## Table 1. Cases, references, and comparable quantities / Tabla 1. Casos, referencias y magnitudes comparables

| Case | Type | Dataset | Reference | Comparable quantities |
| --- | --- | --- | --- | --- |
| `jost_liu_triangle_extended` | `theoretical_case` | `triangle_summary_exact` | `triangle_summary_exact` | Ollivier-Ricci, Forman 1D |
| `jost_liu_bridge_extended` | `theoretical_case` | `bridge_graph_medium` | `bridge_graph_medium` | Ollivier-Ricci, Forman 1D |
| `asai_yamada_dense_extended` | `theoretical_case` | `dense_cluster_summary` | `dense_cluster_summary` | Ollivier-Ricci, Forman 1D |
| `asai_yamada_k4_minus_edge_extended` | `theoretical_case` | `complete_k4_minus_edge` | `complete_k4_minus_edge` | Ollivier-Ricci, Forman 1D |
| `asai_yamada_k5_minus_two_adjacent_edges_extended` | `theoretical_case` | `complete_k5_minus_two_adjacent_edges` | `complete_k5_minus_two_adjacent_edges` | Ollivier-Ricci, Forman 1D |
| `asai_yamada_k5_minus_edge_extended` | `theoretical_case` | `complete_k5_minus_edge` | `complete_k5_minus_edge` | Ollivier-Ricci, Forman 1D |
| `asai_yamada_k6_minus_perfect_matching_extended` | `theoretical_case` | `complete_k6_minus_perfect_matching` | `complete_k6_minus_perfect_matching` | Ollivier-Ricci, Forman 1D |
| `ni_ma_karate_club_extended` | `paper_identical` | `karate_club_graph` | `karate_club_graph` | Ollivier-Ricci, Forman 1D |
| `sreejith_powergraph_ieee118_extended` | `domain_analog` | `powergraph_ieee118` | `powergraph_ieee118_operational` | Ollivier-Ricci, Forman 1D |

## Table 2. Main numerical comparison / Tabla 2. Contraste numerico principal

| Case | Ricci reference | Ricci obtained | Delta Ricci | Forman reference | Forman obtained | Delta Forman |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| `jost_liu_triangle_extended` | 0.750000000000 | 0.750000000000 | 0.0 | 0.000000000000 | 0.000000000000 | 0.0 |
| `jost_liu_bridge_extended` | 0.142857142857 | 0.142857142857 | 0.0 | 0.285714285714 | 0.285714285714 | 0.0 |
| `asai_yamada_dense_extended` | 0.477083333333 | 0.477083333333 | 0.0 | -4.166666666667 | -4.166666666667 | 0.0 |
| `asai_yamada_k4_minus_edge_extended` | 0.533333333333 | 0.533333333333 | 0.0 | -1.200000000000 | -1.200000000000 | 0.0 |
| `asai_yamada_k5_minus_two_adjacent_edges_extended` | 0.500000000000 | 0.500000000000 | 0.0 | -2.500000000000 | -2.500000000000 | 0.0 |
| `asai_yamada_k5_minus_edge_extended` | 0.541666666667 | 0.541666666667 | 0.0 | -3.333333333333 | -3.333333333333 | 0.0 |
| `asai_yamada_k6_minus_perfect_matching_extended` | 0.500000000000 | 0.500000000000 | 0.0 | -4.000000000000 | -4.000000000000 | 0.0 |
| `ni_ma_karate_club_extended` | 0.072150072150 | 0.072150072150 | 0.0 | -11.272727272727 | -11.272727272727 | 0.0 |
| `sreejith_powergraph_ieee118_extended` | -0.064237501854 | -0.064237501854 | 0.0 | -4.588785046729 | -4.588785046729 | 0.0 |

## Table 3. Compact geometric reading / Tabla 3. Lectura geometrica resumida

| Case | Mean Ricci sign | Mean Forman sign | Short reading |
| --- | --- | --- | --- |
| `jost_liu_triangle_extended` | positive | zero | maximal local cohesion in a minimal case |
| `jost_liu_bridge_extended` | weakly positive | weakly positive | explicit structural fragility |
| `asai_yamada_dense_extended` | positive | negative | high density with strong local closure |
| `asai_yamada_k4_minus_edge_extended` | positive | negative | mild erosion of completeness |
| `asai_yamada_k5_minus_two_adjacent_edges_extended` | positive | negative | additional loss of redundancy |
| `asai_yamada_k5_minus_edge_extended` | positive | negative | ordered transition within the family |
| `asai_yamada_k6_minus_perfect_matching_extended` | positive | negative | eroded clique but still cohesive |
| `ni_ma_karate_club_extended` | positive | negative | nontrivial community structure |
| `sreejith_powergraph_ieee118_extended` | negative | negative | fragile and heterogeneous operational network |

## Table 4. Highlighted cases / Tabla 4. Casos destacados

| Case | Comparable result | Relevant additional signal |
| --- | --- | --- |
| `ni_ma_karate_club_extended` | mean Ricci `0.072150072150`, mean Forman `-11.272727272727` | `split_accuracy = 0.941176470588`, `44` triangles, `2` bridges |
| `sreejith_powergraph_ieee118_extended` | mean Ricci `-0.064237501854`, mean Forman `-4.588785046729` | `51` triangles, `5` bridges, `6` articulation points |

## Table 5. Extension coverage / Tabla 5. Cobertura de la extension

| Family | Present in corpus | Note |
| --- | --- | --- |
| Entropic Ricci | yes | present in all extended cases |
| Balanced Forman | yes | present in all cases |
| Lin-Lu-Yau | yes | present in all cases |
| Multiscale Ricci | yes | present in all cases |
| Coarse Ricci | yes | present in all cases |
| `lambda2` global | yes | present in all nontrivial graphs |
| `lambda2` local | yes | present in all cases |
| Heat | yes | present in all nontrivial graphs |
| Effective resistance | yes | present in all cases |
| Menger | yes | present in all cases |
| Knill | yes | present in all cases |
| Clustering | yes | present in all cases |
| Bridges | yes | present in all cases |
| Articulation points | yes | present in all cases |
| Biconnected components | yes | present in all cases |
| `k-core` | yes | present in all cases |
| Triangle motifs | yes | present in all cases |
| 4-cycles | yes | present in all cases |
| Quotient graph | yes | present in all cases |
| `certificate_count` | yes | positive in all cases |

## Table 6. Compact structural anatomy / Tabla 6. Anatomia estructural resumida

| Case | Bridges | Articulation points | Biconnected components | Max core | Triangle motifs | 4-cycles | Quotient nodes | Certificates |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| `jost_liu_triangle_extended` | 0 | 0 | 1 | 2 | 1 | 0 | 1 | 6 |
| `jost_liu_bridge_extended` | 7 | 6 | 7 | 1 | 0 | 0 | 7 | 38 |
| `asai_yamada_dense_extended` | 0 | 0 | 1 | 3 | 9 | 16 | 1 | 6 |
| `ni_ma_karate_club_extended` | 2 | 2 | 4 | 4 | 44 | 145 | 4 | 20 |
| `sreejith_powergraph_ieee118_extended` | 5 | 6 | 7 | 3 | 51 | 55 | 7 | 36 |

## Table 7. Highlighted geometric signals / Tabla 7. Senales geometricas destacadas

| Case | `lambda2` | Entropic Ricci mean | Lin-Lu-Yau mean | Multiscale Ricci mean | Coarse Ricci mean | Menger mean |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| `jost_liu_triangle_extended` | - | 0.000000000000 | 0.000000000000 | 0.000000000000 | 1.000000000000 | 0.333333333333 |
| `jost_liu_bridge_extended` | 0.086741410401 | 0.000000000000 | -0.452380952381 | -0.296560846561 | 0.728571428571 | 0.000000000000 |
| `asai_yamada_dense_extended` | 0.615555276727 | -0.001583348234 | -0.212632275132 | -0.139392269253 | 1.000000000000 | 0.333333333333 |
| `ni_ma_karate_club_extended` | 0.122350038082 | 0.000193960035 | -0.617082850115 | -0.404532090631 | 0.748876802636 | 0.303921568627 |
| `sreejith_powergraph_ieee118_extended` | 0.016301305554 | -0.002912823714 | -0.581916959102 | -0.381478895411 | 0.534154319423 | 0.234463276836 |
