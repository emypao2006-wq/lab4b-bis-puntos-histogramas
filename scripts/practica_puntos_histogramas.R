# practica_puntos_histogramas.R — Práctica guiada 4b-bis (R)
# Completa los pasos marcados con TODO. Ejecuta desde la raíz del repositorio:
#   Rscript scripts/practica_puntos_histogramas.R
#
# Requiere: ggplot2, dplyr.
#
# Reglas del buen gráfico que debes aplicar:
#   - un punto por observación (día de una tienda), no promedios;
#   - jitter pequeño y reproducible para evitar superposición;
#   - título que diga qué se muestra y ejes con unidades;
#   - histogramas comparables: mismos límites y misma escala;
#   - bins elegidos con criterio y justificados con los conteos;
#   - gráficos guardados como archivo en figuras/.

library(ggplot2)
library(dplyr)

# Colores
AZUL <- "#205080"
ORO <- "#8a6d1f"

# Funcion para guardar los graficos
guardar <- function(p, nombre, width = 7, height = 4) {
  ggsave(
    file.path("figuras", paste0(nombre, ".png")),
    plot = p,
    width = width,
    height = height,
    dpi = 150,
    bg = "white"
  )
}

# TODO 0: crea la carpeta figuras/ si no existe.
#         Pista: dir.create("figuras", showWarnings = FALSE)

# ---------------------------------------------------------------------------

dir.create("figuras", showWarnings = FALSE)
# TODO 1: carga data/ventas_express.csv en `ventas` e inspecciona la estructura
#         Pista: read.csv("data/ventas_express.csv"); str(ventas); head(ventas)
# ---------------------------------------------------------------------------
ventas <- read.csv("data/ventas_express.csv")

print("Dimensiones del conjunto de datos")
print(dim(ventas))

print("Estructura de los datos")
str(ventas)

print("Primeras filas")
print(head(ventas))

print("Valores faltantes")
print(colSums(is.na(ventas)))

print("Registros duplicados")
print(sum(duplicated(ventas)))
# ---------------------------------------------------------------------------
# TODO 2: tablas resumen por tienda y por tipo_dia
#         Columnas: n, media, mediana, desv, minimo, maximo.
#         Verifica: 120 registros; 30 por tienda; 80 laborables + 40 de fin de semana.
#         Pista: group_by(...) |> summarise(n = n(), media = mean(ventas), ...)
# ---------------------------------------------------------------------------
# Verificación de registros
print("Registros por tienda")
print(table(ventas$tienda))

print("Registros por tipo de día")
print(table(ventas$tipo_dia))

# Tabla resumen por tienda
resumen_tienda <- ventas |>
  group_by(tienda) |>
  summarise(
    n = n(),
    media = mean(ventas),
    mediana = median(ventas),
    desv = sd(ventas),
    minimo = min(ventas),
    maximo = max(ventas)
  ) |>
  arrange(desc(mediana))

print("Resumen por tienda")
print(resumen_tienda)

# Tabla resumen por tipo de día
resumen_tipo <- ventas |>
  group_by(tipo_dia) |>
  summarise(
    n = n(),
    media = mean(ventas),
    mediana = median(ventas),
    desv = sd(ventas),
    minimo = min(ventas),
    maximo = max(ventas)
  ) |>
  arrange(desc(mediana))

print("Resumen por tipo de día")
print(resumen_tipo)

# Tabla resumen global
resumen_global <- ventas |>
  summarise(
    n = n(),
    media = mean(ventas),
    mediana = median(ventas),
    desv = sd(ventas),
    minimo = min(ventas),
    maximo = max(ventas)
  )

print("Resumen global")
print(resumen_global)

# ---------------------------------------------------------------------------
# TODO 3: ordena las tiendas por mediana descendente y conviértelas en factor.
#         Pista: levels = resumen_tienda$tienda (después de arrange(desc(mediana)))
#         Convierte tipo_dia en factor con niveles c("Laborable", "Fin de semana").
# ---------------------------------------------------------------------------
# Ordenar tiendas por mediana descendente
orden_tienda <- resumen_tienda |> pull(tienda)

print(orden_tienda)

# Convertir las variables en factores
ventas <- ventas |>
  mutate(
    tienda = factor(tienda, levels = orden_tienda),
    tipo_dia = factor(tipo_dia,
                      levels = c("Laborable", "Fin de semana"))
  )

print(head(ventas))
# ---------------------------------------------------------------------------
# TODO 4: gráfico de puntos por tienda
#         - geom_jitter(width = 0.16, height = 0, alpha = 0.65, color = AZUL)
#         - mediana de cada tienda: stat_summary(fun = median, fun.min = median,
#           fun.max = median, geom = "errorbar", width = 0.5, color = ORO)
#         - labs(title, x = "Tienda", y = "Ventas diarias (USD)")
#         - coord_cartesian(ylim = c(0, 4000)) + theme_minimal()
#         - Guardar "puntos_ventas_tienda".
# ---------------------------------------------------------------------------
# Gráfico de puntos por tienda
set.seed(7)

p <- ggplot(ventas, aes(x = tienda, y = ventas)) +
  geom_jitter(
    width = 0.16,
    height = 0,
    alpha = 0.65,
    color = AZUL,
    size = 2
  ) +
  stat_summary(
    fun = median,
    fun.min = median,
    fun.max = median,
    geom = "errorbar",
    width = 0.5,
    color = ORO,
    linewidth = 1.2
  ) +
  labs(
    title = "Ventas diarias por tienda - Piloto Express (30 días)",
    subtitle = "Las líneas doradas representan la mediana de cada tienda",
    x = "Tienda",
    y = "Ventas diarias (USD)"
  ) +
  coord_cartesian(ylim = c(0, 4000)) +
  theme_minimal()

guardar(p, "puntos_ventas_tienda")
# ---------------------------------------------------------------------------
# TODO 5: los mismos puntos, coloreados por tipo_dia
#         - aes(color = tipo_dia) + scale_color_manual(values = c("Laborable" = AZUL,
#           "Fin de semana" = ORO))
#         - Leyenda con labs(color = "Tipo de día").
#         - Guardar "puntos_ventas_tipo_dia".
# ---------------------------------------------------------------------------
# Gráfico de puntos por tipo de día
set.seed(7)

p <- ggplot(ventas, aes(x = tienda, y = ventas,
                        color = tipo_dia)) +
  geom_jitter(
    width = 0.16,
    height = 0,
    alpha = 0.65,
    size = 2
  ) +
  scale_color_manual(
    values = c(
      "Laborable" = AZUL,
      "Fin de semana" = ORO
    )
  ) +
  labs(
    title = "Ventas diarias por tienda y tipo de día",
    x = "Tienda",
    y = "Ventas diarias (USD)",
    color = "Tipo de día"
  ) +
  coord_cartesian(ylim = c(0, 4000)) +
  theme_minimal()

guardar(p, "puntos_ventas_tipo_dia")
# ---------------------------------------------------------------------------
# TODO 6: histogramas de 10 y 40 intervalos
#         - geom_histogram(bins = b, boundary = limites[1], fill = AZUL, color = "white")
#         - limites <- range(ventas$ventas) para que todos los gráficos sean comparables.
#         - coord_cartesian(xlim = c(0, 4000)).
#         - Guardar "hist_bins10" y "hist_bins40".
# ---------------------------------------------------------------------------
# Obtener los límites de las ventas
limites <- range(ventas$ventas)

# Histogramas de 10 y 40 intervalos
for (b in c(10, 40)) {

  cortes <- seq(limites[1], limites[2],
                length.out = b + 1)

  p <- ggplot(ventas, aes(x = ventas)) +
    geom_histogram(
      breaks = cortes,
      closed = "left",
      fill = AZUL,
      color = "white"
    ) +
    labs(
      title = paste0("Distribución de ventas diarias (",
                     b, " intervalos)"),
      x = "Ventas diarias (USD)",
      y = "Días"
    ) +
    coord_cartesian(xlim = c(0, 4000)) +
    theme_minimal()

  guardar(p, paste0("hist_bins", b))
}
# ---------------------------------------------------------------------------
# TODO 7: histograma elegido (20 intervalos) con media y mediana
#         - geom_vline(xintercept = media, color = ORO) y otra discontinua para la mediana.
#         - subtitle que explique qué línea es cuál.
#         - Guardar "hist_bins20".
# ---------------------------------------------------------------------------
# Histograma de 20 intervalos con media y mediana
media <- mean(ventas$ventas)
mediana <- median(ventas$ventas)

# Definir los 20 intervalos
cortes <- seq(limites[1], limites[2],
              length.out = 21)

p <- ggplot(ventas, aes(x = ventas)) +
  geom_histogram(
    breaks = cortes,
    closed = "left",
    fill = AZUL,
    color = "white"
  ) +
  geom_vline(
    xintercept = media,
    color = ORO,
    linewidth = 1.2
  ) +
  geom_vline(
    xintercept = mediana,
    color = "black",
    linetype = "dashed",
    linewidth = 1
  ) +
  labs(
    title = "Distribución de ventas diarias (20 intervalos)",
    subtitle = paste0(
      "Media (línea dorada): ", round(media, 2),
      " USD | Mediana (línea discontinua): ",
      round(mediana, 2), " USD"
    ),
    x = "Ventas diarias (USD)",
    y = "Días"
  ) +
  coord_cartesian(xlim = c(0, 4000)) +
  theme_minimal()

guardar(p, "hist_bins20")
# ---------------------------------------------------------------------------
# TODO 8: histograma por tipo de día (dos paneles)
#         - aes(x = ventas, fill = tipo_dia) + geom_histogram(bins = 20, ...)
#         - facet_wrap(~ tipo_dia, ncol = 2)
#         - geom_vline con la mediana de cada grupo (data = medianas por tipo).
#         - coord_cartesian(xlim = c(0, 4000), ylim = c(0, 30)).
#         - Guardar "hist_por_tipo_dia" (width = 9.2, height = 4).
# ---------------------------------------------------------------------------
# Histograma separado por tipo de día
mediana_tipo <- ventas |>
  group_by(tipo_dia) |>
  summarise(mediana = median(ventas))

print(mediana_tipo)

# Definir los 20 intervalos comunes
cortes <- seq(limites[1], limites[2],
              length.out = 21)

p <- ggplot(ventas, aes(x = ventas, fill = tipo_dia)) +
  geom_histogram(
    breaks = cortes,
    closed = "left",
    color = "white",
    show.legend = FALSE
  ) +
  geom_vline(
    data = mediana_tipo,
    aes(xintercept = mediana),
    color = "black",
    linetype = "dashed",
    linewidth = 0.8
  ) +
  scale_fill_manual(
    values = c(
      "Laborable" = AZUL,
      "Fin de semana" = ORO
    )
  ) +
  facet_wrap(~ tipo_dia, ncol = 2) +
  labs(
    title = "Distribución de ventas diarias por tipo de día",
    subtitle = "Las líneas discontinuas representan la mediana de cada grupo",
    x = "Ventas diarias (USD)",
    y = "Días"
  ) +
  coord_cartesian(
    xlim = c(0, 4000),
    ylim = c(0, 30)
  ) +
  theme_minimal()

guardar(p, "hist_por_tipo_dia", width = 9.2, height = 4)
# ---------------------------------------------------------------------------
# TODO 9: verificación final
#         - Imprime los conteos por bin para 10, 20 y 40 con hist(..., plot = FALSE).
#         - Imprime los 3 valores más bajos y los 3 más altos con su fecha.
#         - Confirma que hay 6 gráficos en figuras/.
# ---------------------------------------------------------------------------
# Conteos por intervalo
for (b in c(10, 20, 40)) {

  cortes <- seq(limites[1], limites[2],
                length.out = b + 1)

  histograma <- hist(
    ventas$ventas,
    breaks = cortes,
    right = FALSE,
    include.lowest = TRUE,
    plot = FALSE
  )

  conteos <- histograma$counts

  cat("\nHistograma de", b, "intervalos\n")
  print(conteos)

  cat("Total de registros:", sum(conteos), "\n")
  cat("Intervalos vacíos:", sum(conteos == 0), "\n")
  cat("Frecuencia máxima:", max(conteos), "\n")
  cat("Amplitud:", round(cortes[2] - cortes[1], 2), "\n")
}

# Tres ventas más bajas
print("Tres ventas más bajas")

ventas |>
  arrange(ventas) |>
  head(3) |>
  print()

# Tres ventas más altas
print("Tres ventas más altas")

ventas |>
  arrange(desc(ventas)) |>
  head(3) |>
  print()

# Venta más alta en días laborables
print("Venta más alta en días laborables")

ventas |>
  filter(tipo_dia == "Laborable") |>
  arrange(desc(ventas)) |>
  head(1) |>
  print()

# Verificación de los seis gráficos
archivos <- c(
  "puntos_ventas_tienda.png",
  "puntos_ventas_tipo_dia.png",
  "hist_bins10.png",
  "hist_bins20.png",
  "hist_bins40.png",
  "hist_por_tipo_dia.png"
)

generados <- sum(file.exists(
  file.path("figuras", archivos)
))

cat("\nGráficos generados:", generados, "de 6\n")
cat("Listo: revisa los gráficos en figuras/\n")
