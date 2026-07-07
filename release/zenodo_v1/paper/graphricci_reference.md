# GraphRicciCurvature Reference Comparison

Comparacion ejecutada contra `GraphRicciCurvature` sobre datasets ya
versionados en Decliv Atlas.

## Resultado principal

- `Ollivier-Ricci` coincide en media con Decliv Atlas en los casos comparados.
- `Forman 1d` coincide en media con Decliv Atlas en los casos comparados.
- `Forman augmented` no coincide por definicion y sirve como contraste de otra
  discretizacion, no como baseline de regresion.

## Tabla

| Dataset | Ollivier mean | Forman 1d mean | Forman augmented mean |
| --- | ---: | ---: | ---: |
| `triangle_summary_exact` | `0.75` | `0.0` | `3.0` |
| `bridge_graph_medium` | `0.142857142857` | `0.285714285714` | `0.285714285714` |
| `dense_cluster_summary` | `0.477083333333` | `-4.166666666667` | `2.583333333333` |
| `complete_k4_minus_edge` | `0.533333333333` | `-1.2` | `1.2` |
| `complete_k5_minus_two_adjacent_edges` | `0.5` | `-2.5` | `-1.5` |
| `complete_k5_minus_edge` | `0.541666666667` | `-3.333333333333` | `3.666666666667` |
| `complete_k6_minus_perfect_matching` | `0.5` | `-4.0` | `2.0` |
| `karate_club_graph` | `0.072150072150` | `-11.272727272727` | `-6.129870129870` |
| `powergraph_ieee118_operational` | `-0.064237501854` | `-4.588785046729` | `-2.443925233645` |

## Lectura

- La coincidencia exacta de `Ollivier-Ricci` y `Forman 1d` se sostiene ahora
  tambien en los nuevos casos theorem-level de clique con aristas removidas.
- La divergencia con `Forman augmented` no es un error de Decliv Atlas: indica una
  familia distinta y por tanto otra semantica geometrica.

## Reproduccion

El script reproducible es:

```bash
python3 scripts/compare_graphricci_reference.py
```

Siempre que el interprete activo tenga instalado `GraphRicciCurvature`.
