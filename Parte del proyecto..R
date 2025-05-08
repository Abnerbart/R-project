# PASO 1: Análisis Exploratorio

# 2 Cargar librerías necesarias
library(tidyverse)  # Para manipulación y gráficos
library(readr)      # Para leer archivos csv
library(ggplot2)    # Para gráficos
library(summarytools) # Para un resumen más detallado

# 3 Leer el archivo CSV
df_wines <- read.csv("C:/Users/Usuario/Desktop/Proyecto/Proyecto/df_wines.csv", sep = ",", header = TRUE)

# 4 Ver las primeras filas
head(df_wines)

# 5 Ver estructura del dataset
str(df_wines)

# 6 Resumen estadístico de las variables numéricas
summary(df_wines)

# 7 Verificar si hay valores faltantes
colSums(is.na(df_wines))

# 8 Gráfico de precios
ggplot(df_wines, aes(x = Price)) +
  geom_histogram(bins = 50, fill = "steelblue", color = "black") +
  labs(title = "Distribución de precios de vinos", x = "Precio", y = "Frecuencia")

# 9 Gráfico de ratings
ggplot(df_wines, aes(x = Rating)) +
  geom_histogram(bins = 30, fill = "darkgreen", color = "black") +
  labs(title = "Distribución de calificaciones de usuarios", x = "Calificación", y = "Frecuencia")
