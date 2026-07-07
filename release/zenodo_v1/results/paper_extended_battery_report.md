# Paper Extended Battery Report

## Qué se corrió

Sobre los casos de paper ya versionados se ejecutó una batería extendida con:

- Forman
- Ricci
- entropic Ricci
- sectional
- Bakry cuando converge de forma estable
- lambda2 global y local
- Knill
- clustering
- balanced Forman
- Lin-Lu-Yau
- multiscale Ricci
- effective resistance
- Menger
- Wasserstein exacta
- spectral heat expansion
- coarse Ricci
- descomposición combinatoria

La baseline congelada es:

- `docs/validation/baselines/paper_extended_battery.json`

Y las tablas derivadas listas para borrador están en:

- `docs/validation/reproductions/paper_extended_battery_summary.csv`
- `docs/validation/reproductions/paper_extended_battery_reference.csv`
- `docs/validation/reproductions/paper_extended_battery_tables.md`

## Resumen por caso

| Caso | Match | Ricci mean | Forman mean | Señal adicional más útil |
| --- | --- | ---: | ---: | --- |
| `triangle_summary_exact` | `theoretical_case` | `0.75` | `0.0` | todo el stock local sale consistente y positivo |
| `bridge_graph_medium` | `theoretical_case` | `0.142857142857` | `0.285714285714` | `7` bridges, `6` articulations, `lambda2=0.086741410401` |
| `dense_cluster_summary` | `theoretical_case` | `0.477083333333` | `-4.166666666667` | `9` triángulos, `16` ciclos-4, `lambda2=0.615555276727` |
| `complete_k4_minus_edge` | `theoretical_case` | `0.533333333333` | `-1.2` | `2` triángulos, `1` ciclo-4, `lambda2=0.975275609495` |
| `complete_k5_minus_two_adjacent_edges` | `theoretical_case` | `0.5` | `-2.5` | `4` triángulos, `5` ciclos-4, `lambda2=0.986383472295` |
| `complete_k5_minus_edge` | `theoretical_case` | `0.541666666667` | `-3.333333333333` | `7` triángulos, `9` ciclos-4, `lambda2=0.796794777046` |
| `complete_k6_minus_perfect_matching` | `theoretical_case` | `0.5` | `-4.0` | `8` triángulos, `15` ciclos-4, `lambda2=1.0` |
| `karate_club_graph` | `paper_identical` | `0.07215007215` | `-11.272727272727` | `split_accuracy=0.941176470588`, `44` triángulos, `2` bridges |
| `powergraph_ieee118` | `domain_analog` | `-0.064237501854` | `-4.588785046729` | `lambda2=0.016301305554`, `5` bridges, `51` triángulos |

## Aportes por encima del paper original

### 1. No solo valida signo o ranking

Ahora cada caso también informa:

- motifs;
- puentes y articulaciones;
- k-core;
- cociente estructural;
- contraste espectral;
- familias geodésicas y combinatorias adicionales.

### 2. Permite contrastar discretizaciones

El caso `dense_cluster_summary` es el mejor ejemplo:

- Ricci sale claramente positiva;
- Forman y balanced Forman salen claramente negativas;
- Lin-Lu-Yau y multiscale Ricci también muestran una lectura distinta.

Eso no es una contradicción. Es señal geométrica adicional.

Los nuevos casos `complete_k4_minus_edge` y
`complete_k5_minus_two_adjacent_edges`, `complete_k5_minus_edge` y
`complete_k6_minus_perfect_matching` añaden otra capa:

- ambos conservan Ricci positiva;
- todos exhiben Forman negativa;
- al aumentar la densidad y el conteo de triángulos, la señal espectral tiende
  a volverse más cohesiva, alcanzando `lambda2 = 1.0` en `K6` menos matching
  perfecto.

Eso deja una familia theorem-level útil para discutir cómo distintas
curvaturas responden a la pérdida controlada de aristas en cliques pequeñas.

### 3. La capa combinatoria ya aporta valor independiente

En `karate_club_graph` y `powergraph_ieee118` la lectura combinatoria por sí
sola ya produce información útil:

- `karate_club_graph`: `2` bridges, `2` articulation points, `44` triángulos
- `powergraph_ieee118`: `5` bridges, `6` articulation points, `51` triángulos

La batería completa permite correlacionar esa estructura con las curvaturas.

## Omisiones declaradas

Hay dos casos donde `Bakry` no queda en la baseline extendida:

- `karate_club_graph`
- `powergraph_ieee118`

Razón:

- el solver no converge establemente bajo este régimen.

La política aplicada es conservadora:

- se omite solo esa familia;
- se preserva el resto de la batería;
- la omisión queda serializada en `omitted_families`.

## Uso para paper propio

La tesis ya puede dejar de ser:

- “reproducimos benchmarks conocidos”.

Y pasar a:

- “sobre benchmarks conocidos, una batería geométrica-combinatoria ampliada
  revela estructura adicional reproducible y comparable entre familias”.
