#1.1 Histograma para mostrar la distribución del precio de los vinos
ggplot(df_wines, aes(x = Price)) + 
  geom_histogram(binwidth = 5, fill = "blue", color = "black", alpha = 0.7) +  # Configura el tamaño de los bins y colores
  labs(title = "Distribución del Precio de Vinos", x = "Precio", y = "Frecuencia")  # Títulos y etiquetas



#2.1 Distribución de precios por tipo de vino
ggplot(df_wines, aes(x = wine_type, y = Price)) + 
  geom_boxplot(fill = "lightblue", color = "black") +  # geom_boxplot crea el gráfico de caja
  labs(title = "Distribución de Precio por Tipo de Vino", x = "Tipo de Vino", y = "Precio")  # Títulos y etiquetas



#3.1 Evolución del precio a lo largo del tiempo (por año)
ggplot(df_wines, aes(x = Year1, y = Price)) + 
  geom_line(group = 1, color = "red") +  # geom_line crea el gráfico de líneas, 'group=1' conecta todos los puntos
  labs(title = "Precio a lo largo del Tiempo", x = "Año", y = "Precio")  # Títulos y etiquetas



#4.1 Distribución de tipos de vino por país
ggplot(df_wines, aes(x = Country, fill = wine_type)) + 
  geom_bar() +  # geom_bar crea las barras
  labs(title = "Distribución de Tipos de Vino por País", x = "País", y = "Frecuencia")  # Títulos y etiquetas


#5.1 Cantidad de valoraciones
ggplot(df_wines, aes(x = Rating, y = Price, size = NumberOfRatings)) + 
  geom_point() +  # geom_point crea los puntos
  labs(title = "Relación entre Rating, Precio y Número de Valoraciones", x = "Rating", y = "Precio")  # Títulos y etiquetas



#6.1 Gráfico de dispersión interactivo usando Plotly
library(plotly)
install.packages("ploty")

plot_ly(df_wines, x = ~Rating, y = ~Price, type = "scatter", mode = "markers")  # type = "scatter" y mode = "markers" crea un gráfico de dispersión

