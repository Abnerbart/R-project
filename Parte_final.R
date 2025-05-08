library(emmeans)
library(ggplot2)

df_wines <- read.csv("C:/Users/Usuario/Desktop/Proyecto/Proyecto/df_wines.csv", sep = ",", header = TRUE)

# 5.1 Modelo lineal
modelo_anova_emmeans <- lm(Price ~ wine_type, data = df_wines)

# 5.2 Anova
anova(modelo_anova_emmeans)

# 5.3 Tukey con emmeans
tukey_emmeans <- emmeans(modelo_anova_emmeans, pairwise ~ wine_type, adjust = "tukey")

# 5.4 Resultados
tukey_emmeans$contrasts
plot(tukey_emmeans$emmeans, comparisons = TRUE)

# --- 5.5 GRAFICO adicional: Boxplot de Price por wine_type ---
ggplot(df_wines, aes(x = wine_type, y = Price, fill = wine_type)) +
  geom_boxplot() +
  labs(title = "Distribución del precio según tipo de vino",
       x = "Tipo de vino", 
       y = "Precio") +
  theme_minimal() +
  theme(legend.position = "none")
