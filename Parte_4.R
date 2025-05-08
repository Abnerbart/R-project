#Archivo
df_wines <- read.csv("C:/Users/Usuario/Desktop/Proyecto/Proyecto/df_wines.csv", sep = ",", header = TRUE)

# 4.1 Validación de los coeficientes del modelo lineal
summary(modelo_lineal)

# 4.2 Modelo lineal
plot(modelo_lineal$residuals)

# 4.3 una comparativa de predidciones
predicciones <- predict(modelo_lineal, newdata = train_data_dummy)

# 4.4 Encabezados
head(predicciones)

# 4.5 Comparar las predicciones con los valores reales
comparacion <- data.frame(Real = df_wines$Price, Prediccion = predicciones)

# 4.6 Encabezados de la comparación
head(comparacion)

library(ggplot2)

# 4.7 Graficar predicciones vs valores reales
ggplot(data = data.frame(Real = df_wines$Price, Prediccion = predicciones), aes(x = Real, y = Prediccion)) +
  geom_point() +
  geom_abline(slope = 1, intercept = 0, color = "red") +  # Línea de referencia (donde Real = Predicción)
  labs(title = "Predicciones vs Valores Reales", x = "Precio Real", y = "Precio Predicho")

# 4.8 Guardar el modelo en un archivo
saveRDS(modelo_lineal, "modelo_lineal.rds")
