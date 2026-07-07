# Paper Reproduction Report

## Alcance

La reproduccion de papers ya no se limita a validar un claim aislado.

Ahora hay dos capas:

1. reproduccion del claim original del paper;
2. bateria extendida Decliv Atlas sobre el mismo grafo para extraer senal
   adicional.

La fuente serializada de esta fase es:

- `docs/validation/baselines/paper_extended_battery.json`

Las tablas listas para escritura están en:

- `docs/validation/reproductions/paper_extended_battery_summary.csv`
- `docs/validation/reproductions/paper_extended_battery_reference.csv`
- `docs/validation/reproductions/paper_extended_battery_tables.md`

## Casos cerrados

### 1. Triangulo teorico

- dataset: `triangle_summary_exact`
- match kind: `theoretical_case`
- Ricci media canonica: `0.75`
- Forman media canonica: `0.0`
- triangulos: `1`
- Bakry disponible: `si`

Lectura:

- el caso elemental coincide con la referencia externa en Ricci y Forman `1d`;
- la bateria extendida deja ver una familia totalmente coherente: Menger,
  Wasserstein exacta, coarse Ricci y sectional salen positivas.

### 2. Puente medio

- dataset: `bridge_graph_medium`
- match kind: `theoretical_case`
- Ricci media canonica: `0.142857142857`
- Forman media canonica: `0.285714285714`
- bridges: `7`
- articulation points: `6`
- lambda2: `0.086741410401`

Lectura:

- el grafo puente queda muy por debajo del triangulo y del caso denso en Ricci;
- la capa combinatoria certifica exactamente la fragilidad del caso;
- Lin-Lu-Yau y multiscale Ricci caen en negativo, aportando contraste adicional
  que el claim original no cubria.

### 3. Casi-clique denso

- dataset: `dense_cluster_summary`
- match kind: `theoretical_case`
- Ricci media canonica: `0.477083333333`
- Forman media canonica: `-4.166666666667`
- triangulos: `9`
- ciclos de longitud 4: `16`
- lambda2: `0.615555276727`

Lectura:

- el clustering local alto preserva Ricci positiva;
- la bateria extendida agrega algo importante: aunque Ricci queda alta, Forman y
  balanced Forman salen claramente negativos, asi que no todas las familias
  leen la densidad de la misma manera;
- esto ya es material de paper propio: no solo se reproduce un claim, se
  contrastan discretizaciones sobre el mismo benchmark.

### 4. Cliques con aristas removidas

- dataset: `complete_k4_minus_edge`
- dataset: `complete_k5_minus_two_adjacent_edges`
- dataset: `complete_k5_minus_edge`
- dataset: `complete_k6_minus_perfect_matching`
- match kind: `theoretical_case`
- Ricci media canonica: `0.533333333333`, `0.5`, `0.541666666667`, `0.5`
- Forman media canonica: `-1.2`, `-2.5`, `-3.333333333333`, `-4.0`

Lectura:

- son casos theorem-level pequeños, controlados y legibles;
- permiten estudiar cómo cambia la señal cuando se remueven aristas de una
  clique sin perder todavía la positividad de Ricci;
- muestran una progresión estructural: más triángulos y más ciclos-4 no
  implican una sola lectura geométrica uniforme;
- refuerzan el discurso de paper propio porque agregan contraste fino entre
  Ricci, Forman, spectral y motifs.

### 5. Karate Club

- dataset: `karate_club_graph`
- match kind: `paper_identical`
- Ricci media canonica: `0.07215007215`
- Forman media canonica: `-11.272727272727`
- split accuracy: `0.941176470588`
- bridges: `2`
- triangulos: `44`
- lambda2: `0.122350038082`
- familias omitidas: `node_bakry`

Lectura:

- la particion historica se recupera en mas de `94%`;
- la señal estructural no depende de una sola familia: puentes, motivos,
  lambda2, coarse Ricci y heat expansion aportan una lectura convergente;
- `Bakry` se omite de forma declarada por no converger establemente en este
  regimen, sin tumbar el resto de la bateria.

### 6. PowerGraph IEEE118

- dataset: `powergraph_ieee118`
- match kind: `domain_analog`
- Ricci media canonica: `-0.064237501854`
- Forman media canonica: `-4.588785046729`
- bridges: `5`
- triangulos: `51`
- lambda2: `0.016301305554`
- familias omitidas: `node_bakry`

Lectura:

- la red publica de potencia ya no solo confirma predominio de Forman negativa;
- tambien exhibe baja cohesion espectral, muchas aristas con Ricci negativa y
  una lectura combinatoria rica en puentes, articulaciones y motifs;
- esto la vuelve un caso fuerte para demo tecnica y para contraste de dominio.

## Contraste externo

En esta fase extendida, la referencia contra `GraphRicciCurvature` queda asi:

- `triangle_summary_exact`: delta Ricci `0.0`, delta Forman `0.0`
- `bridge_graph_medium`: delta Ricci `0.0`, delta Forman `0.0`
- `dense_cluster_summary`: delta Ricci `0.0`, delta Forman `0.0`
- `complete_k4_minus_edge`: delta Ricci `0.0`, delta Forman `0.0`
- `complete_k5_minus_two_adjacent_edges`: delta Ricci `0.0`, delta Forman `0.0`
- `complete_k5_minus_edge`: delta Ricci `0.0`, delta Forman `0.0`
- `complete_k6_minus_perfect_matching`: delta Ricci `0.0`, delta Forman `0.0`
- `karate_club_graph`: delta Ricci `0.0`, delta Forman `0.0`
- `powergraph_ieee118_operational`: delta Ricci `0.0`, delta Forman `0.0`

La divergencia se mantiene solo en `Forman augmented`, que no debe tratarse como
baseline de regresion sino como familia distinta.

## Conclusión

Decliv Atlas ya sostiene tres cosas a la vez:

- reproduce claims de papers;
- contrasta contra un motor externo conocido;
- extrae senal adicional con una bateria mucho mas amplia que la del paper
  original.

Ese tercer punto es el que abre espacio para paper propio.
