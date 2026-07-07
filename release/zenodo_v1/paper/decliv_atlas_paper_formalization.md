# Decliv Atlas Paper Formalization / Formalización de paper Decliv Atlas

## Purpose / Propósito

**EN.** This document formalizes the paper story currently supported by the
workspace evidence. It does not add new results. It defines what Decliv Atlas
claims, what it does not claim, which cases are already frozen, and which
artifacts support each claim.

**ES.** Este documento formaliza la historia del paper que ya está soportada
por la evidencia del workspace. No añade resultados nuevos. Define qué afirma
Decliv Atlas, qué no afirma, qué casos ya están congelados y qué artefactos
respaldan cada claim.

## 1. Core thesis / Tesis central

**EN.** Decliv Atlas is a reproducible geometric-combinatorial battery for
structural graph diagnostics. Its main contribution is not a single curvature
formula, but a controlled multi-family reading of the same graph that keeps
summary, observables, compute output, degradation metadata, and baselines
aligned across versions.

**ES.** Decliv Atlas es una batería geométrica-combinatoria reproducible para
diagnóstico estructural en grafos. Su contribución principal no es una sola
fórmula de curvatura, sino una lectura multirfamilia controlada del mismo
grafo que mantiene alineados summary, observables, compute, metadatos de
degradación y baselines entre versiones.

## 2. Paper-level claim / Claim de nivel paper

The paper claim is intentionally narrow:

1. known benchmark graphs can be reproduced against frozen references;
2. theorem-level dense families reveal stable differential signal across
   curvature families;
3. the combinatorial layer is not auxiliary decoration, but a source of
   independent structural evidence;
4. the system remains versionable because every claim is tied to serialized
   artifacts.

El claim del paper es intencionalmente acotado:

1. los benchmarks conocidos pueden reproducirse contra referencias congeladas;
2. familias densas de nivel teorema revelan señal diferencial estable entre
   familias de curvatura;
3. la capa combinatoria no es decoración auxiliar, sino una fuente
   independiente de evidencia estructural;
4. el sistema sigue siendo versionable porque cada claim queda atado a
   artefactos serializados.

## 3. What the paper is not / Qué no es el paper

**EN.**

- It is not a claim of universal exactness for all graphs.
- It is not a claim that every curvature family must agree numerically.
- It is not a claim that public surfaces expose internal operational semantics.
- It is not a claim that one benchmark suffices to characterize the system.

**ES.**

- No es una afirmación de exactitud universal para todos los grafos.
- No es una afirmación de que toda familia de curvatura deba coincidir
  numéricamente.
- No es una afirmación de que las surfaces públicas expongan semántica
  operativa interna.
- No es una afirmación de que un benchmark baste para caracterizar el sistema.

## 4. Evidence stack / Pila de evidencia

The paper formalization should be anchored in the following frozen artifacts:

- `docs/validation/baselines/paper_extended_battery.json`
- `docs/validation/reproductions/paper_extended_battery_summary.csv`
- `docs/validation/reproductions/paper_extended_battery_reference.csv`
- `docs/validation/reproductions/paper_extended_battery_tables.md`
- `docs/validation/reproductions/paper_extended_battery_report.md`
- `docs/validation/paper_cases.md`
- `docs/validation/comparisons.md`

La formalización debe anclarse en estos artefactos congelados:

- `docs/validation/baselines/paper_extended_battery.json`
- `docs/validation/reproductions/paper_extended_battery_summary.csv`
- `docs/validation/reproductions/paper_extended_battery_reference.csv`
- `docs/validation/reproductions/paper_extended_battery_tables.md`
- `docs/validation/reproductions/paper_extended_battery_report.md`
- `docs/validation/paper_cases.md`
- `docs/validation/comparisons.md`

## 5. Claim taxonomy / Taxonomía de claims

### 5.1 Reproduction claim / Claim de reproducción

**EN.** A reproduction claim is allowed only when the local graph is identical
to the paper case or the paper uses an explicitly equivalent theorem-level
family.

**ES.** Un claim de reproducción sólo es válido cuando el grafo local es
idéntico al caso del paper o el paper usa una familia teórica explícitamente
equivalente.

### 5.2 Analog claim / Claim de análogo

**EN.** A domain analog may support positioning, but it must not be described
as a numerical reproduction.

**ES.** Un análogo de dominio puede apoyar posicionamiento, pero no debe
describirse como reproducción numérica.

### 5.3 Differential claim / Claim diferencial

**EN.** A differential claim states that multiple families produce distinct but
stable readings over the same graph, and that those readings remain useful
under the frozen contract.

**ES.** Un claim diferencial afirma que múltiples familias producen lecturas
distintas pero estables sobre el mismo grafo, y que esas lecturas siguen siendo
útiles bajo el contrato congelado.

## 6. Current frozen cases / Casos congelados actuales

The current paper battery already supports the following:

- `triangle_summary_exact`
- `bridge_graph_medium`
- `dense_cluster_summary`
- `complete_k4_minus_edge`
- `complete_k5_minus_two_adjacent_edges`
- `complete_k5_minus_edge`
- `complete_k6_minus_perfect_matching`
- `karate_club_graph`
- `powergraph_ieee118`

Estos casos ya soportan la batería actual:

- `triangle_summary_exact`
- `bridge_graph_medium`
- `dense_cluster_summary`
- `complete_k4_minus_edge`
- `complete_k5_minus_two_adjacent_edges`
- `complete_k5_minus_edge`
- `complete_k6_minus_perfect_matching`
- `karate_club_graph`
- `powergraph_ieee118`

## 7. Formal result summary / Resumen formal de resultados

### 7.1 Benchmark reproduction

**EN.** `karate_club_graph` is the clearest reproduction anchor. The current
report preserves:

- `split_accuracy = 0.941176470588`
- `44` triangles
- `2` bridges
- `lambda2 = 0.122350038082`

**ES.** `karate_club_graph` es el ancla de reproducción más claro. El reporte
actual preserva:

- `split_accuracy = 0.941176470588`
- `44` triángulos
- `2` bridges
- `lambda2 = 0.122350038082`

### 7.2 Theorem-level dense family

**EN.** The dense family section is the main differential argument. It shows
that positive Ricci can coexist with increasingly negative Forman and changing
spectral cohesion.

**ES.** La sección de familia densa de nivel teorema es el argumento
diferencial principal. Muestra que Ricci positiva puede coexistir con Forman
cada vez más negativa y con cohesión espectral cambiante.

Representative values already frozen in the demo brief:

| Case | Ricci mean | Forman mean | Triangles | Lambda2 |
| --- | ---: | ---: | ---: | ---: |
| `complete_k4_minus_edge` | `0.533333333333` | `-1.2` | `2` | `0.975275609495` |
| `complete_k5_minus_two_adjacent_edges` | `0.5` | `-2.5` | `4` | `0.986383472295` |
| `complete_k5_minus_edge` | `0.541666666667` | `-3.333333333333` | `7` | `0.796794777046` |
| `complete_k6_minus_perfect_matching` | `0.5` | `-4.0` | `8` | `1.0` |

### 7.3 Domain analog

**EN.** `powergraph_ieee118` is a domain analog, not a paper-identical
reproduction. It is still useful because it shows public infrastructure fragility
structure with:

- low cohesion
- negative curvature dominance
- meaningful bridge structure

**ES.** `powergraph_ieee118` es un análogo de dominio, no una reproducción
idéntica del paper. Sigue siendo útil porque muestra fragilidad estructural de
infraestructura pública con:

- baja cohesión
- dominio de curvaturas negativas
- estructura de bridges significativa

## 8. Methods section / Sección de método

The paper should describe Decliv Atlas as three coupled layers:

1. `geometry-contract`: stable contract and semantic metadata.
2. `geo-engine`: exact or controlled numerical geometric families.
3. `decliv-atlas-core` and `service`: product orchestration, degradation, and
   delivery.

El paper debe describir Decliv Atlas como tres capas acopladas:

1. `geometry-contract`: contrato estable y metadata semántica.
2. `geo-engine`: familias geométricas exactas o numéricas controladas.
3. `decliv-atlas-core` y `service`: orquestación de producto, degradación y
   entrega.

### 8.1 Battery families

The current battery can be grouped as follows:

- geometric: Forman, Ricci, balanced Forman, Lin-Lu-Yau, Menger
- spectral: lambda2, local lambda2, heat expansion, coarse Ricci proxies
- combinatorial: bridges, articulation points, k-core, motifs, quotient graphs
- extended diagnostics: entropic Ricci, sectional, Bakry, clustering,
  effective resistance

La batería actual puede agruparse así:

- geométrica: Forman, Ricci, balanced Forman, Lin-Lu-Yau, Menger
- espectral: lambda2, lambda2 local, expansión de calor, proxies de coarse
  Ricci
- combinatoria: bridges, puntos de articulación, k-core, motivos, cocientes
- diagnósticos extendidos: Ricci entrópica, sectional, Bakry, clustering,
  resistencia efectiva

## 9. Reproducibility contract / Contrato de reproducibilidad

A regression is any unannounced change in:

- serialized outputs for frozen cases;
- reference deltas against the paper baselines;
- degradation metadata;
- benchmark-level claims such as split accuracy or sign stability;
- claim class assignment (`paper_identical`, `theoretical_case`,
  `domain_analog`).

Una regresión es cualquier cambio no anunciado en:

- salidas serializadas para casos congelados;
- deltas contra las baselines del paper;
- metadatos de degradación;
- claims de benchmark como precisión de partición o estabilidad de signo;
- clasificación del claim (`paper_identical`, `theoretical_case`,
  `domain_analog`).

## 10. Formal paper outline / Esqueleto formal del paper

### Abstract

Short statement of the battery, the contract, and the evidence stack.

### Introduction

Why a single curvature is insufficient for product-grade structural graph
diagnostics.

### Related work

Only the papers already mapped in `paper_cases.md` and any additional references
that support the frozen cases.

### System

The three-layer architecture and the contract between layers.

### Experimental protocol

Frozen datasets, baseline serialization, comparison rules, and degradation
policy.

### Results

Benchmark reproduction, theorem-level dense family, domain analog, and
combinatorial evidence.

### Discussion

What the battery can say reliably, what it cannot claim yet, and what remains
for formal publication.

### Conclusion

Decliv Atlas is already presentable as a technical system and is close to a
formal paper, but the publication-grade version should still add more frozen
cases, stable figures, and a tighter bibliography.

## 11. Current status / Estado actual

**EN.** The repository is already past the stage of "interesting prototype".
It is a presentable technical system with frozen evidence, a reproducible
battery, and a clear boundary between public surface and internal machinery.

**ES.** El repositorio ya pasó la etapa de "prototipo interesante". Es un
sistema técnico presentable con evidencia congelada, una batería reproducible y
una frontera clara entre superficie pública y maquinaria interna.

**EN.** What remains for a fully formal paper is primarily final copy editing and any later peer-review refinements:

- more frozen figures derived from the same baselines;
- one or two additional `paper_identical` reproductions;
- a stable citation list and final journal formatting.

**ES.** Lo que queda para un paper plenamente formal es principalmente pulido final y, en su caso, ajustes posteriores de revisión por pares:
acabado:

- más figuras congeladas derivadas de las mismas baselines;
- una o dos reproducciones adicionales de tipo `paper_identical`;
- una bibliografía estable y formato final de journal.

## 12. Recommended next step / Siguiente paso recomendado

**EN.** Keep this file as the working formalization, then split it into:

- a paper-ready draft;
- a shorter whitepaper;
- a separate appendix for reproducibility artifacts.

**ES.** Mantener este archivo como formalización de trabajo y luego dividirlo
en:

- borrador listo para paper;
- whitepaper más corto;
- apéndice separado para artefactos de reproducibilidad.
