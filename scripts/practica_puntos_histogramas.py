# practica_puntos_histogramas.py — Práctica guiada 4b-bis (Python)
# Completa los pasos marcados con TODO. Ejecuta desde la raíz del repositorio:
#   python scripts/practica_puntos_histogramas.py
#
# Requiere: pandas, numpy, matplotlib.
#
# Reglas del buen gráfico que debes aplicar:
#   - un punto por observación (día de una tienda), no promedios;
#   - jitter pequeño y reproducible para evitar superposición;
#   - título que diga qué se muestra y ejes con unidades;
#   - histogramas comparables: mismos límites y misma escala;
#   - bins elegidos con criterio y justificados con los conteos;
#   - gráficos guardados como archivo en figuras/.

from pathlib import Path

import matplotlib

matplotlib.use("Agg")  # permite ejecutar sin pantalla

import matplotlib.pyplot as plt
import numpy as np
import pandas as pd
from matplotlib.lines import Line2D

AZUL, ORO = "#205080", "#8a6d1f"
SALIDA = Path("figuras")
SALIDA.mkdir(exist_ok=True)


def guardar(fig, nombre):
    """Guarda la figura como PNG y libera la memoria."""
    fig.tight_layout()
    fig.savefig(SALIDA / f"{nombre}.png", dpi=150, bbox_inches="tight", facecolor="white")
    plt.close(fig)


def main():
    # ------------------------------------------------------------------
    # TODO 1: carga data/ventas_express.csv en `ventas`
    #         Imprime shape, dtypes y las primeras filas.
    #         Pista: pd.read_csv("data/ventas_express.csv")
    # ------------------------------------------------------------------

    ventas = pd.read_csv("data/ventas_express.csv")

    print("Forma y tipos")
    print(ventas.shape)
    print(ventas.dtypes)
    print("Primeras filas")
    print(ventas.head())
    print("Valores faltantes")
    print(ventas.isna().sum())

    print("Registros duplicados")
    print(ventas.duplicated().sum())
    # ------------------------------------------------------------------
    # TODO 2: tablas resumen por tienda y por tipo_dia
    #         Columnas: count, mean, median, std, min, max.
    #         Verifica: 120 registros; 30 por tienda; 80 laborables + 40 de fin de semana.
    #         Pista: ventas.groupby("tienda")["ventas"].agg([...])
    # ------------------------------------------------------------------
    resumen_tienda = (ventas.groupby("tienda")["ventas"]
                     .agg(["count", "mean", "median", "std", "min", "max"])
                     .sort_values("median", ascending=False)
                     .round(2)
    )

    resumen_tipo = (ventas.groupby("tipo_dia")["ventas"]
                     .agg(["count", "mean", "median", "std", "min", "max"])
                     .sort_values("median", ascending=False)
                     .round(2)
    )

    print("Resúmenes por tienda")
    print(resumen_tienda)

    print("Resumen por tipo de día")
    print(resumen_tipo)

    print("Global")
    print(ventas["ventas"].describe().round(2))

    # Verificación de registros
    print("Total de registros:", len(ventas))
    print("Registros por tienda")
    print(ventas["tienda"].value_counts())

    print("Registros por tipo de día")
    print(ventas["tipo_dia"].value_counts())

    # ------------------------------------------------------------------
    # TODO 3: gráfico de puntos por tienda
    #         - Ordena las tiendas por mediana descendente.
    #         - Un punto por observación: ax.scatter(x + jitter, ventas)
    #         - Jitter reproducible: rng = np.random.default_rng(7)
    #           jitter = rng.uniform(-0.16, 0.16, size=len(ventas))
    #         - Marca la mediana de cada tienda con un segmento dorado (ax.hlines).
    #         - Título, xlabel "Tienda", ylabel "Ventas diarias (USD)", ylim (0, 4000).
    #         - Leyenda con la mediana; guardar "puntos_ventas_tienda".
    # ------------------------------------------------------------------

    orden = (
        ventas.groupby("tienda")["ventas"]
        .median()
        .sort_values(ascending=False)
        .index.tolist()
    )

    posicion = {tienda: i for i, tienda in enumerate(orden)}
    print(posicion)

    x = ventas["tienda"].map(posicion).to_numpy(dtype=float)
    print(x)

    # Jitter reproducible
    rng = np.random.default_rng(7)
    jitter = rng.uniform(-0.16, 0.16, size=len(ventas))

    # Gráfico de puntos (scatter plot)
    fig, ax = plt.subplots(figsize=(7, 4))

    ax.scatter(x + jitter, ventas["ventas"], s=30, color=AZUL,
               alpha=0.65, edgecolor="white", linewidth=0.4)

    # Mediana por tienda
    for i, tienda in enumerate(orden):
        mediana = ventas.loc[ventas["tienda"] == tienda, "ventas"].median()
        ax.hlines(mediana, i - 0.25, i + 0.25,
                  color=ORO, linewidth=3,
                  label="Mediana" if i == 0 else None)

    ax.set_xticks(range(len(orden)))
    ax.set_xticklabels(orden)
    ax.set_ylim(0, 4000)
    ax.set_title("Ventas diarias por tienda - Piloto Express (30 días)")
    ax.set_xlabel("Tienda")
    ax.set_ylabel("Ventas diarias (USD)")
    ax.legend(loc="upper right")

    guardar(fig, "puntos_ventas_tienda")

    # ------------------------------------------------------------------
    # TODO 4: los mismos puntos, coloreados por tipo_dia
    #         - Un color por tipo de día (AZUL laborable, ORO fin de semana).
    #         - Leyenda con el título "Tipo de día"; mismo orden de tiendas y mismo jitter.
    #         - Guardar "puntos_ventas_tipo_dia".
    # ------------------------------------------------------------------

    # Los mismos puntos coloreados por tipo de día (2 grupos)
    colores = ventas["tipo_dia"].map({
        "Laborable": AZUL,
        "Fin de semana": ORO
    })

    print("Ventas con puntos agrupados")

    fig, ax = plt.subplots(figsize=(7, 4))

    ax.scatter(x + jitter, ventas["ventas"], s=30, c=colores,
               alpha=0.65, edgecolor="white", linewidth=0.4)

    ax.set_xticks(range(len(orden)))
    ax.set_xticklabels(orden)
    ax.set_ylim(0, 4000)
    ax.set_title("Ventas diarias por tienda y tipo de día")
    ax.set_xlabel("Tienda")
    ax.set_ylabel("Ventas diarias (USD)")

    # Leyenda por tipo de día
    leyenda = [
        Line2D([0], [0], marker="o", color="w",
               markerfacecolor=AZUL, markersize=8,
               label="Laborable"),
        Line2D([0], [0], marker="o", color="w",
               markerfacecolor=ORO, markersize=8,
               label="Fin de semana")
    ]

    ax.legend(handles=leyenda, title="Tipo de día",
              loc="upper right")

    guardar(fig, "puntos_ventas_tipo_dia")

    # ------------------------------------------------------------------
    # TODO 5: histogramas de 10 y 40 intervalos
    #         - Mismos límites en los dos: range=(ventas.min(), ventas.max()).
    #         - Título, xlabel "Ventas diarias (USD)", ylabel "Días", xlim (0, 4000).
    #         - Guardar "hist_bins10" y "hist_bins40".
    # ------------------------------------------------------------------
    # Histogramas
    valores = ventas["ventas"]  # Variable a utilizar

    # Obtener valores mínimos y máximos
    limites = (valores.min(), valores.max())
    media, mediana = valores.mean(), valores.median()

    # Histogramas de 10 y 40 intervalos
    for bins in (10, 40):

        fig, ax = plt.subplots(figsize=(7, 4))

        ax.hist(valores, bins=bins, range=limites,
                color=AZUL, edgecolor="white")

        ax.set_title(f"Distribución de ventas diarias ({bins} intervalos)")
        ax.set_xlabel("Ventas diarias (USD)")
        ax.set_ylabel("Días")
        ax.set_xlim(0, 4000)

        guardar(fig, f"hist_bins{bins}")
    # ------------------------------------------------------------------
    # TODO 6: histograma elegido (20 intervalos) con media y mediana
    #         - ax.axvline para la media (línea sólida) y la mediana (discontinua).
    #         - Leyenda con los valores redondeados.
    #         - Guardar "hist_bins20".
    # ------------------------------------------------------------------
    # Histograma de 20 intervalos con media y mediana
    fig, ax = plt.subplots(figsize=(7, 4))

    ax.hist(valores, bins=20, range=limites,
            color=AZUL, edgecolor="white")

    # Línea vertical de la media
    ax.axvline(media, color="#872116", linewidth=1.8,
               label=f"Media: {media:,.2f} USD")

    # Línea vertical de la mediana
    ax.axvline(mediana, color=ORO, linewidth=1.8,
               linestyle="--",
               label=f"Mediana: {mediana:,.2f} USD")

    ax.set_title("Distribución de ventas diarias (20 intervalos)")
    ax.set_xlabel("Ventas diarias (USD)")
    ax.set_ylabel("Días")
    ax.set_xlim(0, 4000)
    ax.legend(loc="upper right")

    guardar(fig, "hist_bins20")
    # ------------------------------------------------------------------
    # TODO 7: histograma por tipo de día (dos paneles)
    #         - fig, axes = plt.subplots(1, 2, sharex=True, sharey=True)
    #         - Mismos bins (20) y el mismo range en los dos paneles.
    #         - Una línea vertical con la mediana de cada grupo.
    #         - Guardar "hist_por_tipo_dia".
    # ------------------------------------------------------------------

    # El histograma se separa por tipo de día
    fig, axes = plt.subplots(1, 2, figsize=(9, 4),
                             sharex=True, sharey=True)

    # Separar días laborables y fines de semana
    for ax, grupo, color in zip(axes,
                                ["Laborable", "Fin de semana"],
                                [AZUL, ORO]):

        datos = ventas.loc[ventas["tipo_dia"] == grupo, "ventas"]

        ax.hist(datos, bins=20, range=limites,
                color=color, edgecolor="white")

        # Mediana de cada grupo
        ax.axvline(datos.median(), color="black",
                   linewidth=1.8, linestyle="--",
                   label=f"Mediana: {datos.median():,.2f} USD")

        ax.set_title(f"{grupo} (n = {len(datos)})")
        ax.set_xlabel("Ventas diarias (USD)")
        ax.set_xlim(0, 4000)
        ax.legend(loc="upper right", fontsize=8)

    axes[0].set_ylabel("Días")

    fig.suptitle("Distribución de ventas por tipo de día")

    guardar(fig, "hist_por_tipo_dia")

    # ------------------------------------------------------------------
    # TODO 8: verificación final
    #         - Imprime los conteos por bin para 10, 20 y 40
    #           (np.histogram con el mismo range).
    #         - Imprime los 3 valores más bajos y los 3 más altos con su fecha.
    #         - Confirma que hay 6 gráficos en figuras/.
    # ------------------------------------------------------------------
    # Conteos por intervalo
    for bins in (10, 20, 40):

        conteos, bordes = np.histogram(
            valores, bins=bins, range=limites
        )

        print(f"\nHistograma de {bins} intervalos")
        print("Conteos:", conteos)
        print("Total de registros:", conteos.sum())
        print("Intervalos vacíos:", (conteos == 0).sum())
        print("Frecuencia máxima:", conteos.max())
        print("Amplitud:", round(bordes[1] - bordes[0], 2))

    # Tres ventas más bajas
    print("\nTres ventas más bajas")
    print(ventas.nsmallest(3, "ventas").to_string(index=False))

    # Tres ventas más altas
    print("\nTres ventas más altas")
    print(ventas.nlargest(3, "ventas").to_string(index=False))

    # Venta más alta en días laborables
    print("\nVenta más alta en días laborables")
    laborables = ventas[ventas["tipo_dia"] == "Laborable"]
    print(laborables.nlargest(1, "ventas").to_string(index=False))

    # Verificación de los seis gráficos
    archivos = [
        "puntos_ventas_tienda.png",
        "puntos_ventas_tipo_dia.png",
        "hist_bins10.png",
        "hist_bins20.png",
        "hist_bins40.png",
        "hist_por_tipo_dia.png"
    ]

    generados = sum((SALIDA / archivo).exists()
                    for archivo in archivos)

    print("\nGráficos generados:", generados, "de 6")
    print(f"Listo: revisa los gráficos en {SALIDA}/")


if __name__ == "__main__":
    main()
