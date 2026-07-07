# Decliv Atlas Demo Brief / Brief de Demo Decliv Atlas

## Goal / Objetivo

**EN.** Deliver a short, credible walkthrough that shows public value without
depending on internal semantics.  
**ES.** Entregar un recorrido corto y creíble que muestre valor público sin
depender de semántica interna.

## Runtime / Duración

- **EN.** `5` to `8` minutes
- **ES.** `5` a `8` minutos

## Audience / Audiencia

- **EN.** technical buyer, research lead, infrastructure analyst
- **ES.** comprador técnico, líder de investigación, analista de infraestructura

## Demo path / Ruta de demo

### Scene 1. Dense theorem family / Familia densa de nivel teorema

**Datasets.** `complete_k4_minus_edge`,
`complete_k5_minus_two_adjacent_edges`, `complete_k5_minus_edge`,
`complete_k6_minus_perfect_matching`

**Show / Mostrar**

- **EN.** Positive Ricci can coexist with increasingly negative Forman.
- **ES.** Ricci positiva puede coexistir con Forman cada vez más negativa.

| Case | Ricci mean | Forman mean | Triangles | Lambda2 |
| --- | ---: | ---: | ---: | ---: |
| `complete_k4_minus_edge` | `0.533333333333` | `-1.2` | `2` | `0.975275609495` |
| `complete_k5_minus_two_adjacent_edges` | `0.5` | `-2.5` | `4` | `0.986383472295` |
| `complete_k5_minus_edge` | `0.541666666667` | `-3.333333333333` | `7` | `0.796794777046` |
| `complete_k6_minus_perfect_matching` | `0.5` | `-4.0` | `8` | `1.0` |

### Scene 2. Real benchmark / Benchmark real

**Dataset.** `karate_club_graph`

**Show / Mostrar**

- `split_accuracy = 0.941176470588`
- `triangles = 44`
- `bridges = 2`
- `lambda2 = 0.122350038082`

**Point / Punto**

- **EN.** The graph is not only split; the split is structurally explained.
- **ES.** El grafo no sólo se parte; la partición queda estructuralmente
  explicada.

### Scene 3. Infrastructure case / Caso de infraestructura

**Dataset.** `powergraph_ieee118`

**Show / Mostrar**

- `mean_ricci = -0.064237501854`
- `mean_forman = -4.588785046729`
- `bridges = 5`
- `triangles = 51`
- `lambda2 = 0.016301305554`

**Point / Punto**

- **EN.** This is already a credible public-infrastructure fragility story.
- **ES.** Esto ya es una historia creíble de fragilidad en infraestructura
  pública.

### Scene 4. Reproducibility / Reproducibilidad

**Artifacts / Artefactos**

- `docs/validation/baselines/paper_extended_battery.json`
- `docs/validation/reproductions/paper_extended_battery_summary.csv`
- `docs/validation/reproductions/paper_extended_battery_reference.csv`

**Point / Punto**

- **EN.** The presentation is backed by serialized evidence, not by ad hoc
  screenshots.
- **ES.** La presentación está respaldada por evidencia serializada, no por
  capturas ad hoc.

## Closing line / Cierre

**EN.** Decliv Atlas is already presentable because it validates against known
references, surfaces differential geometric signal, and tells a short product
story from frozen evidence.  
**ES.** Decliv Atlas ya es presentable porque se valida contra referencias
conocidas, expone señal geométrica diferencial y cuenta una historia de
producto corta a partir de evidencia congelada.
