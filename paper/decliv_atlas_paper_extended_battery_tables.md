# Paper Extended Battery Tables

## Summary Table

| Case | Match | Nodes | Edges | Ricci mean | Forman mean | Triangles | Bridges | Lambda2 | Omitted |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| triangle_summary_exact | theoretical_case | 3 | 3 | 0.75 | 0 | 1 | 0 |  | - |
| bridge_graph_medium | theoretical_case | 8 | 7 | 0.142857142857 | 0.285714285714 | 0 | 7 | 0.086741410401 | - |
| dense_cluster_summary | theoretical_case | 6 | 12 | 0.477083333333 | -4.166666666667 | 9 | 0 | 0.615555276727 | - |
| complete_k4_minus_edge | theoretical_case | 4 | 5 | 0.533333333333 | -1.2 | 2 | 0 | 0.975275609495 | - |
| complete_k5_minus_two_adjacent_edges | theoretical_case | 5 | 8 | 0.5 | -2.5 | 4 | 0 | 0.986383472295 | - |
| complete_k5_minus_edge | theoretical_case | 5 | 9 | 0.541666666667 | -3.333333333333 | 7 | 0 | 0.796794777046 | - |
| complete_k6_minus_perfect_matching | theoretical_case | 6 | 12 | 0.5 | -4 | 8 | 0 | 1 | - |
| karate_club_graph | paper_identical | 34 | 77 | 0.07215007215 | -11.272727272727 | 44 | 2 | 0.122350038082 | node_bakry |
| powergraph_ieee118 | domain_analog | 118 | 214 | -0.064237501854 | -4.588785046729 | 51 | 5 | 0.016301305554 | node_bakry |

## Reference Alignment

| Case | Ricci canonical | Ricci reference | Delta | Forman canonical | Forman 1d reference | Delta | Forman augmented reference |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| triangle_summary_exact | 0.75 | 0.75 | 0 | 0 | 0 | 0 | 3 |
| bridge_graph_medium | 0.142857142857 | 0.142857142857 | -0 | 0.285714285714 | 0.285714285714 | -0 | 0.285714285714 |
| dense_cluster_summary | 0.477083333333 | 0.477083333333 | -0 | -4.166666666667 | -4.166666666667 | -0 | 2.583333333333 |
| complete_k4_minus_edge | 0.533333333333 | 0.533333333333 | -0 | -1.2 | -1.2 | 0 | 2.4 |
| complete_k5_minus_two_adjacent_edges | 0.5 | 0.5 | 0 | -2.5 | -2.5 | 0 | 2 |
| complete_k5_minus_edge | 0.541666666667 | 0.541666666667 | 0 | -3.333333333333 | -3.333333333333 | 0 | 3.666666666667 |
| complete_k6_minus_perfect_matching | 0.5 | 0.5 | 0 | -4 | -4 | 0 | 2 |
| karate_club_graph | 0.07215007215 | 0.07215007215 | -0 | -11.272727272727 | -11.272727272727 | 0 | -6.12987012987 |
| powergraph_ieee118 | -0.064237501854 | -0.064237501854 | 0 | -4.588785046729 | -4.588785046729 | -0 | -2.443925233645 |
