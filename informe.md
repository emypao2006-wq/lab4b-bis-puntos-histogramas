# Informe — Puntos e histogramas: el piloto Express (Práctica 4b-bis)

**Para:** Gerencia de RetailAndina S.A.  
**De:** Paola Pacheco – Equipo de Business Intelligence  
**Fecha:** 23/12/2026

## Resumen ejecutivo

El análisis de las ventas diarias de las cuatro tiendas del piloto Express permitió identificar diferencias importantes entre los días laborables y los fines de semana. La mediana de ventas fue de USD 1.573,50 en días laborables y USD 2.470,50 durante los fines de semana, lo que representa un incremento aproximado del 57 %. También se identificaron valores atípicos que requieren revisión. Se recomienda considerar el tipo de día para planificar el abastecimiento y la asignación de personal antes de ampliar el formato comercial.

## 1. Datos y verificación

Se analizaron los datos de ventas diarias del piloto RetailAndina Express correspondientes al período comprendido entre el 24 de octubre y el 22 de noviembre de 2026.

| Verificación | Resultado |
|---|---:|
| Registros totales | 120 |
| Tiendas | 4 |
| Días por tienda | 30 |
| Registros de días laborables | 80 |
| Registros de fines de semana | 40 |
| Valores faltantes | 0 |
| Registros duplicados | 0 |

Se comprobó que las cuatro tiendas cuentan con 30 días de información cada una (4 × 30 = 120), distribuidos en 80 registros laborables y 40 de fin de semana. La misma cobertura temporal permite comparar las ventas de manera equitativa, evitando que las diferencias se deban a una mayor cantidad de días registrados en alguna tienda.

## 2. Tabla resumen

### Por tienda

| Tienda | n | Media (USD) | Mediana (USD) | Desv. est. (USD) | Mín. (USD) | Máx. (USD) |
|---|---:|---:|---:|---:|---:|---:|
| Samborondón | 30 | 2115,33 | 1858,00 | 547,47 | 1566 | 3781 |
| Cumbayá | 30 | 1999,33 | 1780,00 | 456,50 | 1445 | 2738 |
| El Inca | 30 | 1788,97 | 1589,50 | 440,37 | 1274 | 2558 |
| El Batán | 30 | 1569,70 | 1482,00 | 503,36 | 320 | 2472 |

### Por tipo de día

| Tipo de día | n | Media (USD) | Mediana (USD) | Desv. est. (USD) | Mín. (USD) | Máx. (USD) |
|---|---:|---:|---:|---:|---:|---:|
| Laborable | 80 | 1583,09 | 1573,50 | 242,69 | 1025 | 2534 |
| Fin de semana | 40 | 2438,83 | 2470,50 | 473,28 | 320 | 3781 |
| **Todos** | **120** | **1868,33** | **1731,50** | **525,93** | **320** | **3781** |

**Interpretación:** Samborondón presenta la mediana más alta, con USD 1858,00, aunque también registra la mayor variabilidad en sus ventas. Al comparar los tipos de día, se observa que la mediana de los fines de semana supera en USD 897,00 a la de los días laborables. La mediana resulta más representativa frente a los valores atípicos, debido a que es menos sensible a las ventas extremadamente altas o bajas.

## 3. Gráfico de puntos

### Ventas diarias por tienda

<p align="center">
  <img src="figuras/puntos_ventas_tienda.png" width="480">
</p>

**Figura 1.** Distribución de las ventas diarias por tienda con sus respectivas medianas.

**Interpretación:** Samborondón registra la mayor mediana, con USD 1858, mientras que El Batán presenta la menor, con USD 1482. El gráfico permite identificar la dispersión de las ventas y valores extremos como USD 3781 y USD 320, que pasarían desapercibidos al representar únicamente los promedios.

### Ventas diarias por tipo de día

<p align="center">
  <img src="figuras/puntos_ventas_tipo_dia.png" width="480">
</p>

**Figura 2.** Distribución de las ventas diarias según el tipo de día.

**Interpretación:** Se distinguen dos agrupaciones de ventas. Los días laborables presentan una mediana de USD 1573,50 y los fines de semana de USD 2470,50. Destaca una venta laborable de USD 2534 en Cumbayá, cuyo comportamiento se aproxima al de un fin de semana.

## 4. Histogramas y elección de intervalos

Los histogramas se construyeron utilizando los mismos límites de ventas, desde USD 320 hasta USD 3781, con el propósito de comparar cómo cambia la distribución al modificar el número de intervalos.

### Histograma de 10 intervalos

<p align="center">
  <img src="figuras/hist_bins10.png" width="420">
</p>

**Figura 3.** Distribución de ventas diarias con 10 intervalos.

**Interpretación:** El histograma permite observar la distribución general de las ventas, con una frecuencia máxima de 42 registros y 2 intervalos vacíos. Sin embargo, su amplitud de USD 346,10 agrupa valores muy diferentes y dificulta identificar detalles de la distribución.

### Histograma de 20 intervalos

<p align="center">
  <img src="figuras/hist_bins20.png" width="420">
</p>

**Figura 4.** Distribución de ventas diarias con 20 intervalos, media y mediana.

**Interpretación:** Se identifican dos concentraciones principales con frecuencias de 26 y 15 registros, separadas por un intervalo de 4 observaciones. La amplitud de USD 173,05 permite distinguir con mayor claridad los diferentes niveles de ventas.

### Histograma de 40 intervalos

<p align="center">
  <img src="figuras/hist_bins40.png" width="420">
</p>

**Figura 5.** Distribución de ventas diarias con 40 intervalos.

**Interpretación:** Al aumentar el número de intervalos se obtiene mayor detalle, pero también aparecen fluctuaciones que dificultan la interpretación. Se registran 17 intervalos vacíos y una frecuencia máxima de 15 observaciones, lo que genera una distribución más fragmentada.

### Comparación de intervalos

| Bins | Lectura | Problema |
|---:|---|---|
| 10 | Frecuencia máxima de 42 y 2 intervalos vacíos. | Se pierde detalle por la amplitud de los intervalos. |
| 20 | Dos picos de 26 y 15 registros y 7 intervalos vacíos. | Existe cierta pérdida de detalle individual. |
| 40 | Frecuencia máxima de 15 y 17 intervalos vacíos. | Exceso de fragmentación y ruido visual. |

**Bins elegidos:** 20 intervalos.

**Justificación:** Se eligieron 20 intervalos porque permiten mantener un equilibrio entre el nivel de detalle y la facilidad de interpretación. Se distinguen dos concentraciones principales de ventas sin presentar la agrupación excesiva de los 10 intervalos ni las fluctuaciones observadas con 40.

**Media y mediana:** La media es de USD 1868,33 y la mediana de USD 1731,50, con una diferencia de USD 136,83. Las ventas elevadas de los fines de semana y los valores extremos superiores incrementan el promedio. Por esta razón, la media general resulta insuficiente para representar el comportamiento típico de ambos grupos.

## 5. Histograma por tipo de día

<p align="center">
  <img src="figuras/hist_por_tipo_dia.png" width="580">
</p>

**Figura 6.** Comparación de las ventas diarias entre días laborables y fines de semana utilizando los mismos intervalos y escalas.

**Interpretación:** Al separar las ventas por tipo de día, se observa que cada grupo presenta una concentración principal. Los días laborables registran una mediana de USD 1573,50, mientras que los fines de semana alcanzan USD 2470,50 y presentan mayor dispersión. La forma bimodal del histograma general se explica por la combinación de estos dos grupos con diferentes niveles de ventas. Por ello, analizarlos por separado permite comprender mejor el comportamiento de la demanda.

## 6. Días atípicos

Se identificaron tres días con ventas que se alejan del comportamiento habitual de sus respectivos grupos.

| Fecha | Día | Tienda | Tipo de día | Ventas (USD) | Explicación plausible |
|---|---|---|---|---:|---|
| 15/11/2026 | Domingo | El Batán | Fin de semana | 320 | Posible cierre anticipado o inconveniente operativo, debido a que únicamente se registraron 8 clientes. |
| 21/11/2026 | Sábado | Samborondón | Fin de semana | 3781 | Una promoción especial pudo incrementar la afluencia de clientes, alcanzando 103 compradores. |
| 06/11/2026 | Viernes | Cumbayá | Laborable | 2534 | Una promoción o evento cercano pudo generar una demanda superior a la habitual, con 62 clientes. |

**Interpretación:** El caso de Cumbayá permite comprender la importancia de analizar los datos por grupos. Una venta de USD 2534 podría considerarse habitual durante un fin de semana, pero representa el valor más elevado entre los días laborables, superando en USD 569 al segundo registro más alto de este grupo. Las causas propuestas son hipótesis que deberían verificarse con los registros operativos de cada tienda.

## 7. Interpretación para gerencia

Las ventas del piloto Express presentan dos patrones de comportamiento diferenciados, con una mediana un 57 % superior durante los fines de semana. Los registros del 6, 15 y 21 de noviembre requieren una revisión de las condiciones operativas de cada tienda. Se recomienda ajustar el abastecimiento y la distribución del personal según el tipo de día, así como ampliar el período de análisis antes de tomar decisiones de expansión.

**Herramientas utilizadas:** Python (pandas, NumPy y Matplotlib) y R (dplyr y ggplot2). Ambos lenguajes permitieron comprobar la consistencia de los resultados estadísticos y gráficos.

**Repositorio de GitHub:** [Práctica 4b-bis - Puntos e histogramas](https://github.com/emypao2006-wq/lab4b-bis-puntos-histogramas)

