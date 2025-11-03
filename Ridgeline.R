# Script carga visualización Ridgeline

# Se cargan las librerías
library(tidyverse)
library(ggridges)
library(viridis)

# Se carga csv
df <- readr::read_csv("C:/Users/dsara/OneDrive/Documentos/Master Ciencia de Datos/Semestre 4/Visualización de datos/PEC2/weather_year.csv")

# Se asegura que los formatos sean correctos
df$clean_date <- as.Date(df$clean_date)
df$year <- as.factor(df$year)

# se cambia el orden de los datos, para que aparezcan primero los años pasados
df$year <- fct_rev(df$year)

# Se representa gráficamente el dataset con Ridgeline
ggplot(df, aes(
  x = temp_c,
  y = year,
  fill = after_stat(x)
)) +
  geom_density_ridges_gradient(
    scale = 3,
    rel_min_height = 0.01
  ) +
  scale_fill_viridis(
    name = "Temp (°C)",
    option = "C"
  ) +
  labs(
    title = "Distribución anual de temperaturas",
    x = "Temperatura (°C)",
    y = "Año"
  ) +
  theme_ridges() +
  theme_bw() +
  theme(
    legend.position = "right"
  )

# Se guarda la representación en un archivo
ggsave(
  "C:/Users/dsara/OneDrive/Documentos/Master Ciencia de Datos/Semestre 4/Visualización de datos/PEC2/ridgeline.png",
  width = 10,
  height = 6,
  dpi = 300
)