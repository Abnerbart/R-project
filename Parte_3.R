# 3.1 install.packages("caret")
library(caret)

df_wines <- read.csv("C:/Users/Usuario/Desktop/Proyecto/Proyecto/df_wines.csv", sep = ",", header = TRUE)

# 3.2 Transformación de variables categoricas a factores
df_wines$Country <- factor(df_wines$Country)
df_wines$Region <- factor(df_wines$Region)
df_wines$Winery <- factor(df_wines$Winery)
df_wines$wine_type <- factor(df_wines$wine_type)

# 3.3 Crear variables dummy para las variables categóricas (sin la columna Price)
dummy_vars <- dummyVars(Price ~ Country + Region + Winery + wine_type, data = df_wines)

train_data_dummy <- predict(dummy_vars, newdata = df_wines)  # Cambia 'train_data' por 'df_wines'
train_data_dummy <- data.frame(train_data_dummy)  # Convierte a dataframe
train_data_dummy$Price <- df_wines$Price  # Añadir la columna Price al dataframe de variables dummy

# 3.4 Entrenar el modelo con las variables dummy
modelo_lineal <- lm(Price ~ ., data = train_data_dummy)

# 3.5 Para el conjunto de prueba, aplicar las mismas transformaciones
test_data_dummy <- predict(dummy_vars, newdata = test_data)
test_data_dummy <- data.frame(test_data_dummy)

# 3.6 Comprobación de que la columna 'Price' esté también en el conjunto de prueba transformado
test_data_dummy$Price <- test_data$Price

# 3.7 Predicciones
predicciones <- predict(modelo_lineal, newdata = test_data_dummy)

# 3.8 Comparar las predicciones con los valores reales
comparacion <- data.frame(ValorReal = test_data$Price, Prediccion = predicciones)

# 3.9 Ver las primeras filas de la comparación
head(comparacion)
