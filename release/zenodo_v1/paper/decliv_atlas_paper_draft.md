---
title: "Decliv Atlas: Curvature Benchmark Reproduction and Extended Structural Geometry on Graphs"
subtitle: "A reproducible corpus for reference-case comparison and documented geometric extension"
author: "Diego Armando Alfaro Reséndiz"
date: "2026-07-25"
lang: en
documentclass: article
fontsize: 10pt
geometry:
  - margin=20mm
header-includes:
  - |
    ```{=latex}
    \usepackage{pdflscape}
    ```
---

**Título en español.** Decliv Atlas: reproducción de benchmarks de curvatura y geometría estructural extendida sobre grafos<br>
**Subtítulo.** Un corpus reproducible para contraste con casos de referencia y una extensión geométrica documentada

## Resumen / Abstract

**ES.** Este trabajo presenta un corpus de resultados geométricos sobre grafos que une dos exigencias que con frecuencia aparecen separadas: la reproducción de frentes comparables de curvatura y la ampliación estructural y geométrica sobre los mismos casos de estudio. Sobre benchmarks teóricos, casos idénticos de referencia y casos análogos de dominio, obtenemos consistencia empírica en magnitudes comparables de Ollivier-Ricci y Forman 1D cuando existen datasets y formulaciones alineables [R1, R2, R3, R4, R5]. Sobre esos mismos grafos ampliamos el campo observable con curvaturas y derivados adicionales, incluyendo variantes entrópicas, balanceadas y multiescala, señales espectrales, resistencia efectiva, curvatura de Menger y descomposición anatómica mediante puentes, puntos de articulación, componentes biconexas, k-core, motivos y grafos cociente. Las referencias computacionales previas se usan como puntos reproducibles de contraste cuando están disponibles [R6]. La lectura del conjunto se sostiene en una semántica explícita de evidencia, con distinción entre regímenes de cálculo, omisiones y degradaciones declaradas. El aporte principal es, por tanto, doble: un frente replicable de contraste y una ampliación documentada del espacio geométrico observable sobre grafos no triviales.

**EN.** This work presents a corpus of graph-geometric results that brings together two demands that often remain separate: reproduction of comparable curvature fronts and structural-geometric enlargement over the same study cases. On theoretical benchmarks, identical reference cases, and domain-analog cases, we obtain empirical consistency for comparable Ollivier-Ricci and 1D Forman quantities whenever aligned datasets and formulations are available [R1, R2, R3, R4, R5]. On those same graphs, we expand the observable field with additional curvatures and derived quantities, including entropic, balanced, and multiscale variants, spectral signals, effective resistance, Menger curvature, and anatomical decomposition through bridges, articulation points, biconnected components, k-core structure, motifs, and quotient graphs. Prior computational references are used as reproducible comparison points whenever they are available [R6]. Interpretation of the corpus is grounded in an explicit evidence semantics that distinguishes computational regimes, omissions, and declared degradations. The main contribution is therefore twofold: a replicable comparison front and a documented enlargement of the observable geometric space over nontrivial graphs.

## 1. Introducción / Introduction

**ES.** El estudio geométrico de grafos ha producido una literatura amplia alrededor de distintas nociones de curvatura discreta, junto con benchmarks teóricos, casos de contraste y aplicaciones sobre redes reales [R1, R2, R5]. Sin embargo, esos resultados suelen quedar repartidos entre familias específicas de curvatura, conjuntos de datos particulares y artefactos de validación que no siempre conversan entre sí. El problema no es la escasez de resultados, sino su dispersión: cada frente dice algo verdadero, pero no siempre lo dice en compañía del resto. Por eso sigue siendo valioso reunir un corpus que, allí donde existan referencias reproducibles, conserve comparabilidad; y que, sobre esos mismos casos, prolongue la observación hacia otras curvaturas, derivados geométricos y anatomías estructurales.

Este trabajo se sitúa exactamente en ese punto. No presenta una discusión sobre disponibilidad de software ni una enumeración de capacidades aisladas. Presenta, más bien, un conjunto de resultados geométricos y estructurales organizados con disciplina suficiente para que su lectura no se rompa al pasar de una familia a otra. El frente comparable y la extensión no aparecen aquí como planos rivales, sino como dos movimientos de una misma operación documental: primero se fija continuidad con referencias alineables; después se ensancha el campo observable sin abandonar los mismos grafos.

La contribución principal es doble. Por una parte, organizamos un frente reproducible de contraste sobre casos teóricos, casos idénticos de referencia y casos análogos de dominio, en el que las magnitudes comparables de Ollivier-Ricci y Forman 1D conservan consistencia empírica cuando existen datasets y formulaciones alineables [R1, R2, R3, R4, R5]. Por otra parte, extendemos esos mismos grafos con un corpus más amplio de resultados que incorpora variantes adicionales de curvatura, señales espectrales, derivados geométricos locales y una anatomía estructural basada en puentes, puntos de articulación, componentes biconexas, k-core, motivos y grafos cociente. La extensión no pretende reemplazar el frente comparable; lo rodea, lo continúa y lo vuelve más legible.

Para sostener esta lectura, los resultados se interpretan bajo una semántica explícita de evidencia. Cada bloque calculado se presenta con su régimen de cómputo, sus omisiones efectivas cuando aparecen y sus degradaciones declaradas cuando corresponden. De este modo, el valor del corpus no depende solamente de la coincidencia con referencias comparables, sino también de la trazabilidad interna del resultado, de la coherencia entre familias geométricas y estructurales, y de la claridad con la que se delimita el alcance interpretativo de cada magnitud reportada.

En ese marco, las contribuciones del trabajo pueden resumirse en cuatro puntos. Primero, organizamos un frente reproducible de contraste sobre casos teóricos, casos idénticos de referencia y casos análogos de dominio para magnitudes comparables de curvatura en grafos. Segundo, extendemos esos mismos casos con un corpus geométrico y estructural más amplio, que incluye variantes adicionales de curvatura, señales espectrales y descomposición anatómica del grafo. Tercero, presentamos esos resultados bajo una semántica explícita de evidencia que distingue regímenes de cálculo, omisiones y degradaciones declaradas. Cuarto, reunimos todo ello en una forma documental apta para análisis comparativo, lectura estructural y ampliación posterior sobre grafos no triviales. La Sección 2 describe el corpus de casos y el criterio de comparabilidad. La Sección 3 presenta el frente reproducible de contraste. La Sección 4 desarrolla la extensión geométrica y estructural sobre los mismos grafos. La Sección 5 discute la semántica de evidencia y el alcance interpretativo de los resultados. Finalmente, las Secciones 6 y 7 condensan discusión, límites, hallazgos y continuidad.

**EN.** The geometric study of graphs has produced a broad literature around different notions of discrete curvature, together with theoretical benchmarks, comparison cases, and applications to real-world networks [R1, R2, R5]. Yet these results are often scattered across specific curvature families, particular datasets, and validation artifacts that do not always speak to one another. The problem is not lack of results, but dispersion: each front says something true, though not always in the company of the others. For that reason, it remains valuable to assemble a corpus that preserves comparability wherever reproducible references exist and that, over those same cases, prolongs observation toward additional curvatures, derived geometric quantities, and structural anatomies.

This work is positioned precisely at that point. It does not offer a discussion about software availability, nor a list of isolated capabilities. Rather, it presents a set of geometric and structural results organized with enough discipline that their reading does not break when moving from one family to another. The comparable front and the extension do not appear here as rival planes, but as two movements of the same documentary operation: first, continuity with alignable references is fixed; then, the observable field is widened without leaving the same graphs behind.

The main contribution is twofold. On the one hand, we organize a reproducible comparison front over theoretical cases, identical reference cases, and domain-analog cases, in which comparable Ollivier-Ricci and 1D Forman quantities retain empirical consistency whenever aligned datasets and formulations are available [R1, R2, R3, R4, R5]. On the other hand, we extend those same graphs with a broader corpus of results that incorporates additional curvature variants, spectral signals, local geometric derivatives, and a structural anatomy based on bridges, articulation points, biconnected components, k-core structure, motifs, and quotient graphs. The extension does not seek to replace the comparable front; it surrounds it, continues it, and makes it more legible.

To support this reading, results are interpreted under an explicit evidence semantics. Each computed block is presented together with its computational regime, its effective omissions when they occur, and its declared degradations whenever applicable. In this way, the value of the corpus does not depend solely on agreement with comparable references, but also on the internal traceability of the result, on coherence across geometric and structural families, and on the clarity with which the interpretive scope of each reported quantity is delimited.

Within this framework, the contributions of the work can be summarized in four points. First, we organize a reproducible comparison front over theoretical cases, identical reference cases, and domain-analog cases for comparable graph-curvature quantities. Second, we extend those same cases with a broader geometric and structural corpus, including additional curvature variants, spectral signals, and anatomical graph decomposition. Third, we present these results under an explicit evidence semantics that distinguishes computational regimes, omissions, and declared degradations. Fourth, we assemble all of this into a documentary form suitable for comparative analysis, structural reading, and later extension over nontrivial graphs. Section 2 describes the case corpus and the comparability criterion. Section 3 presents the reproducible comparison front. Section 4 develops the geometric and structural extension over the same graphs. Section 5 discusses evidence semantics and the interpretive scope of the results. Sections 6 and 7 summarize discussion, limitations, findings, and continuity.

## 2. Corpus de casos y criterio de comparabilidad / Case corpus and comparability criterion

### 2.1 Casos considerados / Considered cases

**ES.** El corpus de este trabajo reúne tres tipos de casos. El primero corresponde a casos teóricos de referencia, construidos para observar comportamientos geométricos discretos bien identificables bajo variaciones controladas de conectividad, densidad local y estructura de ciclo [R1, R2]. En este grupo se incluyen grafos elementales como el triángulo, grafos tipo puente, clústeres densos y familias de grafos completos con aristas removidas. El segundo tipo corresponde a casos idénticos de referencia, es decir, grafos ampliamente usados en la literatura y disponibles en forma directamente reutilizable para contraste. En el corpus actual, el caso más representativo de este grupo es `karate_club_graph` [R3, R4, R7]. El tercer tipo corresponde a casos análogos de dominio, donde el interés principal no es la coincidencia exacta con una instancia de referencia puramente teórica, sino la posibilidad de contrastar resultados geométricos sobre modelos de redes eléctricas con estructura no trivial. En esta categoría situamos `powergraph_ieee118`, una topología de benchmark derivada del dataset público PowerGraph; aquí el contraste es de dominio, no una reproducción literal de una red operativa ni de su estado eléctrico [R5, A4].

**EN.** The corpus assembled in this work brings together three types of cases. The first corresponds to theoretical reference cases, constructed to expose well-identifiable discrete geometric behaviors under controlled variations of connectivity, local density, and cycle structure [R1, R2]. This group includes elementary graphs such as the triangle, bridge-like graphs, dense clusters, and families of complete graphs with removed edges. The second type corresponds to identical reference cases, namely graphs that are widely used in the literature and available in a form directly reusable for comparison. In the current corpus, the most representative case in this group is `karate_club_graph` [R3, R4, R7]. The third type corresponds to domain-analog cases, where the main interest is not exact coincidence with a purely theoretical reference instance, but the possibility of contrasting geometric results on nontrivial power-system network models. In this category we place `powergraph_ieee118`, a benchmark topology derived from the public PowerGraph dataset; the comparison is domain-level and is not presented as a literal reproduction of an operating grid or its electrical state [R5, A4].

### 2.2 Finalidad del corpus / Purpose of the corpus

**ES.** El corpus no se organiza solamente como colección de datasets, sino como espacio de lectura comparativa. Su función es doble. Por una parte, permite verificar que ciertas magnitudes comparables de curvatura conservan continuidad con referencias reproducibles cuando existe una formulación alineable sobre el mismo caso o sobre una instancia estrechamente análoga. Por otra parte, permite prolongar la observación sobre esos mismos grafos hacia familias adicionales de magnitudes geométricas y estructurales que rara vez aparecen reunidas en un mismo frente experimental. La utilidad del corpus está precisamente en esa doble respiración: contrasta donde puede contrastar, y extiende donde ya es legítimo extender.

**EN.** The corpus is not organized merely as a collection of datasets, but as a space for comparative reading. Its function is twofold. On the one hand, it allows us to verify that certain comparable curvature quantities remain continuous with reproducible references whenever an alignable formulation exists on the same case or on a closely analogous instance. On the other hand, it allows us to prolong observation over those same graphs toward additional families of geometric and structural quantities that rarely appear assembled within a single experimental front. The value of the corpus lies precisely in that dual movement: it compares wherever comparison is possible, and it extends wherever extension is already legitimate.

### 2.3 Criterio de comparabilidad / Comparability criterion

**ES.** Un resultado se considera directamente comparable cuando, en la medida de lo posible, concurren tres condiciones: el caso estudiado coincide con un dataset ya usado en la literatura o en una referencia computacional reproducible; la magnitud reportada responde a una formulación alineable con la de esa referencia; y la agregación utilizada para el contraste puede expresarse sin ambigüedad relevante. Cuando estas condiciones se satisfacen, el contraste se formula en términos de coincidencia empírica sobre magnitudes comparables. En el corpus actual, esto ocurre principalmente para los frentes de Ollivier-Ricci y Forman 1D. Fuera de ese núcleo, el corpus distingue entre casos teóricos comparables, casos idénticos de referencia y casos análogos de dominio. No todo debe medirse con la misma vara; pero sí conviene decir con claridad qué vara está operando en cada tramo del trabajo.

**EN.** A result is considered directly comparable whenever, as far as possible, three conditions hold: the studied case coincides with a dataset already used in the literature or in a reproducible computational reference; the reported quantity follows a formulation that can be aligned with that reference; and the aggregation used for the comparison can be expressed without relevant ambiguity. When these conditions are satisfied, comparison is stated in terms of empirical agreement on comparable quantities. In the current corpus, this occurs mainly for the Ollivier-Ricci and 1D Forman fronts. Outside that core, the corpus distinguishes among comparable theoretical cases, identical reference cases, and domain-analog cases. Not everything must be measured with the same yardstick, but it is useful to state clearly which yardstick is operating in each part of the work.

## 3. Frente reproducible de contraste / Reproducible comparison front

### 3.1 Magnitudes comparables consideradas / Comparable quantities considered

**ES.** El frente reproducible de contraste se concentra en aquellas magnitudes cuya formulación y agregación permiten una comparación suficientemente limpia con referencias computacionales ya disponibles. En el corpus actual, este papel lo cumplen principalmente Ollivier-Ricci y Forman 1D [R1, R2, R6]. Su función es proporcionar un núcleo de contraste sobre el cual pueda sostenerse la extensión posterior hacia otras curvaturas, derivados y descriptores estructurales. Dicho de otro modo: aquí se fija el suelo. Todo lo demás se apoya en la firmeza con la que este primer frente resiste la comparación.

**EN.** The reproducible comparison front is concentrated on those quantities whose formulation and aggregation permit sufficiently clean comparison with already available computational references. In the current corpus, this role is primarily played by Ollivier-Ricci and 1D Forman [R1, R2, R6]. Their function is to provide a comparison core on top of which the later extension toward other curvatures, derived quantities, and structural descriptors can be supported. Put differently, this is the ground floor. Everything else rests on the solidity with which this first front withstands comparison.

### 3.2 Tabla de casos y referencias / Case and reference table

**Tabla 1 / Table 1. Casos, referencias y magnitudes comparables / Cases, references, and comparable quantities**

| Caso / Case | Tipo / Type | Dataset | Referencia / Reference | Magnitudes comparables / Comparable quantities |
| --- | --- | --- | --- | --- |
| `jost_liu_triangle_extended` | teórico / theoretical | `triangle_summary_exact` | `triangle_summary_exact` | Ollivier-Ricci, Forman 1D |
| `jost_liu_bridge_extended` | teórico / theoretical | `bridge_graph_medium` | `bridge_graph_medium` | Ollivier-Ricci, Forman 1D |
| `asai_yamada_dense_extended` | teórico / theoretical | `dense_cluster_summary` | `dense_cluster_summary` | Ollivier-Ricci, Forman 1D |
| `asai_yamada_k4_minus_edge_extended` | teórico / theoretical | `complete_k4_minus_edge` | `complete_k4_minus_edge` | Ollivier-Ricci, Forman 1D |
| `asai_yamada_k5_minus_two_adjacent_edges_extended` | teórico / theoretical | `complete_k5_minus_two_adjacent_edges` | `complete_k5_minus_two_adjacent_edges` | Ollivier-Ricci, Forman 1D |
| `asai_yamada_k5_minus_edge_extended` | teórico / theoretical | `complete_k5_minus_edge` | `complete_k5_minus_edge` | Ollivier-Ricci, Forman 1D |
| `asai_yamada_k6_minus_perfect_matching_extended` | teórico / theoretical | `complete_k6_minus_perfect_matching` | `complete_k6_minus_perfect_matching` | Ollivier-Ricci, Forman 1D |
| `ni_ma_karate_club_extended` | idéntico / identical | `karate_club_graph` | `karate_club_graph` | Ollivier-Ricci, Forman 1D |
| `sreejith_powergraph_ieee118_extended` | análogo de dominio / domain-analog | `powergraph_ieee118` | `powergraph_ieee118_operational` | Ollivier-Ricci, Forman 1D |

### 3.3 Tabla principal de contraste numérico / Main numerical comparison table

**ES.** La Tabla 2 muestra el frente comparable efectivo del corpus. En todos los casos cubiertos, los promedios de Ollivier-Ricci y Forman 1D reproducen exactamente los valores de referencia serializados dentro del umbral del experimento. La coincidencia es numérica, pero no solo numérica: al avanzar de un triángulo elemental a una red operativa no trivial, la continuidad no se rompe. El corpus conserva alineación sin perder legibilidad geométrica.

**EN.** Table 2 shows the effective comparable front of the corpus. Across all covered cases, Ollivier-Ricci and 1D Forman averages reproduce the serialized reference values exactly within the experiment threshold. The agreement is numerical, but not merely numerical: from an elementary triangle to a nontrivial operational network, continuity does not break. The corpus preserves alignment without losing geometric legibility.

**Tabla 2 / Table 2. Contraste numérico principal / Main numerical comparison**

| Caso / Case | Ricci ref. | Ricci obtenido / obtained | Delta Ricci | Forman ref. | Forman obtenido / obtained | Delta Forman |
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

### 3.4 Tabla de lectura geométrica resumida / Compact geometric reading table

**Tabla 3 / Table 3. Lectura geométrica resumida / Compact geometric reading**

| Caso / Case | Signo Ricci medio / Mean Ricci sign | Signo Forman medio / Mean Forman sign | Lectura breve / Short reading |
| --- | --- | --- | --- |
| `jost_liu_triangle_extended` | positivo / positive | nulo / zero | cohesión local máxima en caso mínimo / maximal local cohesion in a minimal case |
| `jost_liu_bridge_extended` | positivo débil / weakly positive | positivo débil / weakly positive | fragilidad estructural explícita / explicit structural fragility |
| `asai_yamada_dense_extended` | positivo / positive | negativo / negative | densidad alta con cierre local fuerte / high density with strong local closure |
| `asai_yamada_k4_minus_edge_extended` | positivo / positive | negativo / negative | erosión leve de completitud / mild erosion of completeness |
| `asai_yamada_k5_minus_two_adjacent_edges_extended` | positivo / positive | negativo / negative | pérdida adicional de redundancia / additional loss of redundancy |
| `asai_yamada_k5_minus_edge_extended` | positivo / positive | negativo / negative | transición ordenada dentro de la familia / ordered transition within the family |
| `asai_yamada_k6_minus_perfect_matching_extended` | positivo / positive | negativo / negative | clique erosionada pero cohesionada / eroded clique but still cohesive |
| `ni_ma_karate_club_extended` | positivo / positive | negativo / negative | estructura comunitaria no trivial / nontrivial community structure |
| `sreejith_powergraph_ieee118_extended` | negativo / negative | negativo / negative | topología de benchmark frágil y heterogénea / fragile and heterogeneous benchmark topology |

### 3.5 Casos destacados / Highlighted cases

**Tabla 4 / Table 4. Casos destacados / Highlighted cases**

| Caso / Case | Resultado comparable / Comparable result | Señal adicional relevante / Relevant additional signal |
| --- | --- | --- |
| `ni_ma_karate_club_extended` | Ricci medio `0.072150072150`, Forman medio `-11.272727272727` | `split_accuracy = 0.941176470588`, `44` triángulos, `2` bridges |
| `sreejith_powergraph_ieee118_extended` | Ricci medio `-0.064237501854`, Forman medio `-4.588785046729` | `51` triángulos, `5` bridges, `6` articulation points |

**ES.** En conjunto, estas tablas muestran que el frente reproducible de contraste no se reduce a una colección de coincidencias puntuales. Los resultados conservan, al mismo tiempo, igualdad empírica en las magnitudes comparables y legibilidad geométrica entre casos densos, frágiles, comunitarios y operativos. Donde la literatura ofrecía piezas dispersas, aquí aparece una secuencia que puede leerse de corrido.

**EN.** Taken together, these tables show that the reproducible comparison front is not reducible to a collection of pointwise coincidences. The results preserve, at the same time, empirical equality in comparable quantities and geometric legibility across dense, fragile, community-structured, and operational cases. Where the literature offered scattered pieces, a readable sequence appears here.

## 4. Extensión geométrica y estructural sobre los mismos grafos / Geometric and structural extension over the same graphs

### 4.1 Alcance de la extensión / Scope of the extension

**ES.** Una vez fijado el frente reproducible de contraste, el siguiente paso consiste en ampliar la observación geométrica sobre los mismos casos. Esta ampliación no introduce un corpus distinto ni altera el criterio experimental de base; extiende la lectura sobre los mismos grafos hacia familias adicionales de curvatura, señales espectrales, derivados geométricos locales y descomposición anatómica. La decisión es metodológicamente importante porque evita la fuga fácil hacia ejemplos nuevos cuando lo difícil y lo útil es permanecer en los mismos objetos y mirar más hondo.

**EN.** Once the reproducible comparison front has been established, the next step is to broaden geometric observation over the same cases. This broadening does not introduce a different corpus or alter the underlying experimental criterion; it extends the reading of the same graphs toward additional curvature families, spectral signals, local geometric derivatives, and anatomical decomposition. This choice is methodologically important because it avoids the easy escape toward new examples when the difficult and useful task is to remain with the same objects and look more deeply.

### 4.2 Cobertura de la extensión / Extension coverage

**Tabla 5 / Table 5. Cobertura de la extensión / Extension coverage**

| Familia / Family | Presencia en el corpus / Present in corpus | Observación / Note |
| --- | --- | --- |
| Entropic Ricci | sí / yes | presente en todos los casos del corpus extendido |
| Balanced Forman | sí / yes | presente en todos los casos |
| Lin-Lu-Yau | sí / yes | presente en todos los casos |
| Multiscale Ricci | sí / yes | presente en todos los casos |
| Coarse Ricci | sí / yes | presente en todos los casos |
| `lambda2` global | sí / yes | presente en todos los grafos no triviales |
| `lambda2` local | sí / yes | presente en todos los casos |
| Heat | sí / yes | presente en todos los grafos no triviales |
| Effective resistance | sí / yes | presente en todos los casos |
| Menger | sí / yes | presente en todos los casos |
| Knill | sí / yes | presente en todos los casos |
| Clustering | sí / yes | presente en todos los casos |
| Bridges | sí / yes | presente en todos los casos |
| Articulation points | sí / yes | presente en todos los casos |
| Biconnected components | sí / yes | presente en todos los casos |
| `k-core` | sí / yes | presente en todos los casos |
| Triangle motifs | sí / yes | presente en todos los casos |
| 4-cycles | sí / yes | presente en todos los casos |
| Quotient graph | sí / yes | presente en todos los casos |
| `certificate_count` | sí / yes | positivo en todos los casos |

### 4.3 Anatomía estructural resumida / Compact structural anatomy

**Tabla 6 / Table 6. Anatomía estructural resumida / Compact structural anatomy**

| Caso / Case | Bridges | Articulation points | Biconnected components | Max core | Triangle motifs | 4-cycles | Quotient nodes | Certificates |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| `jost_liu_triangle_extended` | 0 | 0 | 1 | 2 | 1 | 0 | 1 | 6 |
| `jost_liu_bridge_extended` | 7 | 6 | 7 | 1 | 0 | 0 | 7 | 38 |
| `asai_yamada_dense_extended` | 0 | 0 | 1 | 3 | 9 | 16 | 1 | 6 |
| `ni_ma_karate_club_extended` | 2 | 2 | 4 | 4 | 44 | 145 | 4 | 20 |
| `sreejith_powergraph_ieee118_extended` | 5 | 6 | 7 | 3 | 51 | 55 | 7 | 36 |

### 4.4 Señales geométricas destacadas / Highlighted geometric signals

**Tabla 7 / Table 7. Señales geométricas destacadas / Highlighted geometric signals**

| Caso / Case | `lambda2` | Entropic Ricci mean | Lin-Lu-Yau mean | Multiscale Ricci mean | Coarse Ricci mean | Menger mean |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| `jost_liu_triangle_extended` | - | 0.000000000000 | 0.000000000000 | 0.000000000000 | 1.000000000000 | 0.333333333333 |
| `jost_liu_bridge_extended` | 0.086741410401 | 0.000000000000 | -0.452380952381 | -0.296560846561 | 0.728571428571 | 0.000000000000 |
| `asai_yamada_dense_extended` | 0.615555276727 | -0.001583348234 | -0.212632275132 | -0.139392269253 | 1.000000000000 | 0.333333333333 |
| `ni_ma_karate_club_extended` | 0.122350038082 | 0.000193960035 | -0.617082850115 | -0.404532090631 | 0.748876802636 | 0.303921568627 |
| `sreejith_powergraph_ieee118_extended` | 0.016301305554 | -0.002912823714 | -0.581916959102 | -0.381478895411 | 0.534154319423 | 0.234463276836 |

### 4.5 Lectura conjunta / Joint reading

**ES.** La principal ganancia interpretativa de la extensión aparece cuando las familias geométricas y estructurales se leen juntas y no por separado. En el grafo puente, por ejemplo, la linealidad de la estructura, el alto número de puentes y articulaciones, y la baja conectividad espectral componen una imagen coherente de fragilidad sostenida por escasa redundancia. En `karate_club_graph`, en cambio, la señal espectral de separación, la abundancia de triángulos y la profundidad de core sitúan la lectura en un entorno de comunidad densa pero no homogénea. En `powergraph_ieee118`, la negatividad media de ciertas magnitudes comparables se acompaña de una anatomía con puntos de corte, bloques estructurales y conectividad espectral baja, reforzando la lectura de una topología de benchmark heterogénea y estructuralmente vulnerable. Esta lectura es topológica y no constituye por sí sola una evaluación de estabilidad eléctrica. La cifra aislada sugiere; la constelación de observables empieza a explicar.

**EN.** The main interpretive gain of the extension appears when geometric and structural families are read together rather than in isolation. In the bridge-like graph, for instance, the linearity of the structure, the high number of bridges and articulation points, and the low spectral connectivity compose a coherent picture of fragility sustained by low redundancy. In `karate_club_graph`, by contrast, the spectral split signal, the abundance of triangles, and the depth of the core place geometric reading in an environment of dense but nonhomogeneous community structure. In `powergraph_ieee118`, the negative mean of certain comparable quantities is accompanied by an anatomy with cut points, structural blocks, and low spectral connectivity, supporting a reading of a heterogeneous and structurally vulnerable benchmark topology. This is a topological reading and does not by itself constitute an electrical-stability assessment. The isolated figure suggests; the observable constellation begins to explain.

## 5. Semántica de evidencia y alcance interpretativo / Evidence semantics and interpretive scope

### 5.1 Necesidad de una semántica explícita / Need for explicit evidence semantics

**ES.** Un corpus geométrico como el presentado aquí no puede leerse como simple acumulación de valores numéricos. La coexistencia, dentro del mismo conjunto de casos, de magnitudes comparables, familias extendidas, señales espectrales, derivados locales y anatomía estructural exige una disciplina adicional de interpretación. Esa disciplina se formula mediante una semántica explícita de evidencia, cuyo propósito es indicar qué tipo de lectura sostiene cada bloque de resultados y bajo qué condiciones debe ser entendido. Sin esa capa, la abundancia de resultados corre el riesgo de volverse ruido; con ella, la heterogeneidad empieza a tener forma.

**EN.** A geometric corpus such as the one presented here cannot be read as a mere accumulation of numerical values. The coexistence, within the same set of cases, of comparable quantities, extended families, spectral signals, local derivatives, and structural anatomy requires an additional discipline of interpretation. That discipline is formulated through an explicit evidence semantics whose purpose is to indicate what type of reading each block of results supports and under which conditions it should be understood. Without that layer, result abundance risks becoming noise; with it, heterogeneity begins to take shape.

### 5.2 Regímenes de cálculo y clases de resultado / Computational regimes and result classes

**ES.** Los resultados del corpus no pertenecen todos a una única clase epistemológica. Algunas magnitudes entran en un régimen directamente comparable con referencias ya existentes; otras forman parte de una ampliación geométrica documentada sobre los mismos casos; otras funcionan como derivados espectrales o estructurales cuya interpretación depende de su integración con el resto del conjunto. Esta distinción permite separar resultados comparables, resultados extendidos y resultados derivados o interpretativos, sin forzar sobre todos ellos una promesa única que no podrían cumplir del mismo modo.

**EN.** The results in the corpus do not all belong to a single epistemic class. Some quantities fall into a regime directly comparable with existing references; others belong to a documented geometric extension over the same cases; still others function as spectral or structural derivatives whose interpretation depends on their integration with the rest of the set. This distinction makes it possible to separate comparable results, extended results, and derived or interpretive results without forcing upon them a single promise they could not all sustain in the same way.

### 5.3 Omisiones y degradaciones declaradas / Declared omissions and degradations

**ES.** La semántica de evidencia incluye el tratamiento explícito de omisiones y degradaciones. Cuando una familia no entra limpiamente en un caso dado, esa ausencia no se oculta ni se reabsorbe en una apariencia de completitud homogénea; se registra como omisión efectiva del corpus. En el corpus actual, `node_bakry` queda omitida en `karate_club_graph` y `powergraph_ieee118`, y esa omisión forma parte del resultado documentado. La honestidad formal aquí no empobrece el trabajo: le da peso. Un corpus vale también por lo que se niega a fingir.

**EN.** Evidence semantics also includes explicit treatment of omissions and degradations. When a family does not enter cleanly into a given case, that absence is neither hidden nor reabsorbed into an appearance of homogeneous completeness; it is recorded as an effective omission of the corpus. In the current corpus, `node_bakry` remains omitted in `karate_club_graph` and `powergraph_ieee118`, and that omission is part of the documented result. Formal honesty does not weaken the work here; it gives it weight. A corpus is also judged by what it refuses to pretend.

### 5.4 Trazabilidad y alcance interpretativo / Traceability and interpretive scope

**ES.** La autoridad del corpus depende, en parte, de la trazabilidad con la que cada resultado puede situarse dentro del experimento. Esto incluye la identificación del caso, la magnitud calculada, el frente al que pertenece, la presencia o ausencia de omisiones y la continuidad o no con referencias comparables. Cada bloque del corpus debe interpretarse según el tipo de autoridad que efectivamente posee: continuidad empírica, extensión documentada o lectura integrada. La semántica de evidencia no jerarquiza de forma dogmática esas clases; las ordena para que el lector no confunda confirmación, ampliación y composición.

**EN.** The authority of the corpus depends, in part, on the traceability with which each result can be located within the experiment. This includes identification of the case, the computed quantity, the front to which it belongs, the presence or absence of omissions, and whether continuity with comparable references exists. Each block of the corpus must be interpreted according to the type of authority it actually possesses: empirical continuity, documented extension, or integrated reading. Evidence semantics does not dogmatically rank these classes; it orders them so that the reader does not confuse confirmation, enlargement, and composition.

## 6. Discusión / Discussion

### 6.1 Lo que muestra el corpus / What the corpus shows

**ES.** El corpus muestra que la reproducción de magnitudes comparables y la ampliación geométrica sobre los mismos grafos no son tareas incompatibles. En los casos estudiados, ambas pueden sostenerse de manera simultánea sin que la extensión desordene el frente comparable. Esto permite pasar de una validación puntual de curvaturas aisladas a una lectura más compuesta del grafo, en la que la estructura, el espectro y las familias geométricas adicionales aportan contexto a los resultados clásicos. En ese paso ocurre algo metodológicamente importante: la curvatura deja de ser un dato solitario y comienza a respirar dentro de una ecología de observables.

**EN.** The corpus shows that reproduction of comparable quantities and geometric enlargement over the same graphs are not incompatible tasks. In the studied cases, both can be sustained simultaneously without the extension disordering the comparable front. This makes it possible to move from pointwise validation of isolated curvatures toward a more composite graph reading, in which structure, spectrum, and additional geometric families provide context for classical results. In that movement, something methodologically important happens: curvature ceases to be a solitary datum and begins to breathe within an ecology of observables.

### 6.2 Lo que queda más sólido / What remains most solid

**ES.** El tramo más sólido del trabajo es el frente comparable de Ollivier-Ricci y Forman 1D sobre los casos donde existen referencias alineables. Ahí el corpus no solo conserva coincidencia cuantitativa, sino también continuidad geométrica entre casos densos, frágiles, comunitarios y operativos. Esa base da suficiente estabilidad para que la extensión posterior no se lea como proliferación arbitraria de observables. Primero se prueba que el suelo aguanta; luego se construye encima.

**EN.** The most solid part of the work is the comparable Ollivier-Ricci and 1D Forman front on cases where alignable references exist. There, the corpus preserves not only quantitative agreement, but also geometric continuity across dense, fragile, community-structured, and operational cases. This base provides enough stability so that the subsequent extension is not read as an arbitrary proliferation of observables. First the ground is shown to hold; only then is construction raised on top of it.

### 6.3 Lo que añade realmente la extensión / What the extension actually adds

**ES.** La extensión añade densidad interpretativa. Su interés principal no está en incorporar más magnitudes de manera acumulativa, sino en permitir que varios frentes de lectura recaigan sobre el mismo caso. Cuando esto ocurre, el resultado deja de ser una cifra aislada y pasa a formar parte de una descripción geométrica más plena del grafo. Lo decisivo no es que haya más columnas en una tabla, sino que varias de ellas comiencen a hablar entre sí.

**EN.** The extension adds interpretive density. Its main interest does not lie in incorporating more quantities in a merely accumulative way, but in allowing several reading fronts to fall upon the same case. When this happens, the result ceases to be an isolated figure and becomes part of a fuller geometric description of the graph. What matters is not simply that a table acquires more columns, but that several of them begin to speak to one another.

### 6.4 Límite efectivo del trabajo / Effective limitation of the work

**ES.** El límite principal del trabajo no es la falta de resultados, sino la asimetría entre el frente comparable y la amplitud de la extensión. No todas las familias incorporadas cuentan hoy con un contraste externo igualmente limpio, y no todas están disponibles sin omisiones en todos los casos. Esto no invalida el corpus, pero sí obliga a leerlo como un cuerpo de resultados estratificado por niveles de autoridad y no como una superficie homogénea. El trabajo gana precisamente cuando reconoce esa estratificación en vez de disimularla.

**EN.** The main limitation of the work is not the lack of results, but the asymmetry between the comparable front and the breadth of the extension. Not all incorporated families currently have equally clean external comparison, and not all are available without omissions in every case. This does not invalidate the corpus, but it does require it to be read as a body of results stratified by authority levels rather than as a homogeneous surface. The work becomes stronger precisely when it acknowledges that stratification instead of masking it.

### 6.5 Consecuencia metodológica / Methodological consequence

**ES.** La consecuencia metodológica más importante es que un corpus geométrico puede ser fuerte sin fingir uniformidad total. En este trabajo, la solidez proviene de la articulación entre comparación reproducible, extensión documentada y alcance interpretativo explícito. No hay necesidad de elegir entre sobriedad y amplitud: lo que hace falta es un orden de evidencia que permita que ambas convivan.

**EN.** The most important methodological consequence is that a geometric corpus can be strong without pretending total uniformity. In this work, solidity comes from the articulation among reproducible comparison, documented enlargement, and explicit interpretive scope. There is no need to choose between restraint and breadth; what is required is an evidence order that allows both to coexist.

## 7. Conclusiones / Conclusions

### 7.1 Síntesis de hallazgos / Summary of findings

**ES.** Este trabajo presentó un corpus de resultados geométricos sobre grafos que combina un frente reproducible de contraste con una extensión estructural y geométrica sobre los mismos casos. Sobre benchmarks teóricos, casos idénticos de referencia y casos análogos de dominio, las magnitudes comparables de Ollivier-Ricci y Forman 1D conservaron continuidad empírica cuando existieron referencias alineables. Sobre esos mismos grafos, el corpus incorporó curvaturas adicionales, señales espectrales, derivados locales y anatomía estructural, permitiendo una lectura más compuesta del objeto geométrico.

**EN.** This work presented a corpus of graph-geometric results that combines a reproducible comparison front with a structural and geometric enlargement over the same cases. Over theoretical benchmarks, identical reference cases, and domain-analog cases, comparable Ollivier-Ricci and 1D Forman quantities preserved empirical continuity whenever alignable references existed. Over those same graphs, the corpus incorporated additional curvatures, spectral signals, local derivatives, and structural anatomy, enabling a more composite reading of the geometric object.

### 7.2 Valor principal del corpus / Main value of the corpus

**ES.** El valor principal del corpus no reside únicamente en reproducir un subconjunto comparable de resultados, ni únicamente en ampliar el inventario geométrico disponible, sino en articular ambos planos sobre los mismos casos sin confundir sus alcances. Esa articulación permite que comparación, extensión e interpretación formen parte de una misma superficie documental, con trazabilidad explícita y lectura disciplinada del resultado. Allí donde muchos trabajos deben elegir entre confirmar o explorar, este corpus intenta mostrar que ambas operaciones pueden convivir si se declara con precisión qué promete cada una.

**EN.** The main value of the corpus lies neither solely in reproducing a comparable subset of results nor solely in enlarging the available geometric inventory, but in articulating both planes over the same cases without confusing their scopes. That articulation allows comparison, enlargement, and interpretation to belong to the same documentary surface, with explicit traceability and disciplined reading of the result. Where many works must choose between confirming and exploring, this corpus attempts to show that both operations can coexist if one states precisely what each of them promises.

### 7.3 Alcance y continuidad / Scope and continuity

**ES.** El corpus no debe entenderse como cierre del espacio geométrico sobre grafos, sino como una base organizada para ampliaciones futuras. Su continuidad natural consiste en incorporar nuevos casos, ampliar los frentes comparables cuando existan referencias reproducibles adicionales y seguir profundizando la lectura conjunta de curvatura, espectro y estructura. En ese sentido, la contribución del trabajo no es solo el conjunto de resultados actuales, sino también la forma en que esos resultados quedan dispuestos para ser leídos, discutidos y extendidos sin perder su hilo.

**EN.** The corpus should not be understood as a closure of the geometric space on graphs, but as an organized basis for future enlargements. Its natural continuity consists in incorporating new cases, expanding comparable fronts whenever additional reproducible references become available, and further deepening the joint reading of curvature, spectrum, and structure. In that sense, the contribution of the work is not only the present set of results, but also the way in which those results are arranged so that they may be read, discussed, and extended without losing their thread.

## Working references / Referencias de trabajo

- `[R1]` Jost, J., and Liu, S. *Ollivier's Ricci curvature, local clustering and curvature-dimension inequalities on graphs.* arXiv:1103.4037.
- `[R2]` Asai, M., and Yamada, T. *Ollivier Ricci curvature on graphs obtained by removing edges from complete graphs.* arXiv:2605.30830.
- `[R3]` Ni, C.-C., Lin, Y.-Y., Gao, J., Gu, X., and Saucan, E. *Community detection on networks with Ricci flow.* Scientific Reports 9, 9984 (2019). Preprint trail: arXiv:1907.03993.
- `[R4]` Ma, L., and Yang, S. *A modified Ricci flow on arbitrary weighted graph.* arXiv:2408.09435.
- `[R5]` Sreejith, R. P., et al. *Forman curvature for complex networks.* Journal of Statistical Mechanics: Theory and Experiment 2016(6), 063206. Preprint trail: arXiv:1603.00386.
- `[R6]` GraphRicciCurvature reference engine, compared through the frozen artifact [graphricci_reference.md](graphricci_reference.md).
- `[R7]` Zachary, W. W. *An information flow model for conflict and fission in small groups.* Journal of Anthropological Research 33(4), 452-473 (1977).

## Artifact citations / Citas de artefactos

- `[A1]` Frozen extended baseline: [paper_extended_battery.json](paper_extended_battery.json)
- `[A2]` Summary table artifact: [decliv_atlas_paper_extended_battery_summary.csv](decliv_atlas_paper_extended_battery_summary.csv)
- `[A3]` Reference alignment artifact: [decliv_atlas_paper_extended_battery_reference.csv](decliv_atlas_paper_extended_battery_reference.csv)
- `[A4]` PowerGraph IEEE118 dataset manifest: [manifest.json](../datasets/paper_dataset_export/external/powergraph_ieee118/manifest.json)
