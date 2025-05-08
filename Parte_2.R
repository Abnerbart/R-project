  # 2.1 Cargar librerías necesarias
  library(tidyverse)
  df_wines <- read.csv("C:/Users/Usuario/Desktop/Proyecto/Proyecto/df_wines.csv", sep = ",", header = TRUE)
  
  
  #2.2 Verificamos qué variables deben ser factores
  df_wines$Country <- as.factor(df_wines$Country)
  df_wines$Region <- as.factor(df_wines$Region)
  df_wines$Winery <- as.factor(df_wines$Winery)
  df_wines$wine_type <- as.factor(df_wines$wine_type)
  
  # 2.3 Limpieza de valores NA en variables importantes
  df_wines_clean <- df_wines %>% drop_na(Price, Rating, `NumberOfRatings`, Year1)
  
  # 2.4 Dividir datos en train (80%) y test (20%)
  set.seed(123)  # Para que la división sea reproducible
  n <- nrow(df_wines_clean)
  train_indices <- sample(seq_len(n), size = 0.8 * n)
  
  train_data <- df_wines_clean[train_indices, ]
  test_data <- df_wines_clean[-train_indices, ]
  
  # 2.5 Entrenar un modelo de regresión lineal
  modelo_lineal <- lm(Price ~ Rating + `NumberOfRatings` + Year1 + Country + Region + Winery + wine_type, data = train_data)
  
  # 2.6 Resumen del modelo
  summary(modelo_lineal)