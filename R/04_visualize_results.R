# Benötigte Bibliotheken laden
library(ggplot2)

# Laden der nötigen Daten
p_values <- read.csv("results/tables/p_values.csv")
adjusted_p_values <- read.csv("results/tables/adjusted_p_values.csv")

# Vergleichs-Balkendiagramm

# Anzahl der signifikanten Variablen vor und nach der Korrektur
significant_before <- length(which(p_values < 0.05))
significant_after <- length(which(adjusted_p_values < 0.05))

# Daten für das Balkendiagramm vorbereiten
comparison_data <- data.frame(
  Phase = c("Vor Bonferroni-Korrektur", "Nach Bonferroni-Korrektur"),
  Anzahl = c(significant_before, significant_after)
)

# Balkendiagramm erstellen
ggplot(comparison_data, aes(x = Phase, y = Anzahl, fill = Phase)) +
  geom_bar(stat = "identity", width = 0.5) +
  labs(
    title = "Vergleich der Anzahl signifikanter Variablen",
    subtitle = "Vor und nach der Bonferroni-Korrektur",
    x = "Phase",
    y = "Anzahl signifikanter Variablen"
  ) +
  scale_fill_manual(values = c("blue", "orange")) +
  theme_minimal() +
  geom_text(aes(label = Anzahl), vjust = -0.5, size = 4)


# Scatterplot der P-Werte vor Bonferroni-Korrektur
# Daten vorbereiten: Variablen (x1 bis x50) und ihre p-Werte
scatter_data <- data.frame(
  Variable = factor(paste0("x", 1:50), levels = paste0("x", 1:50)),  # Als Faktor mit expliziter Reihenfolge,
  p_value = p_values[, 1]  # Hier wird die erste Spalte des p_values-Dataframes extrahiert
)

# Farbige Markierung nach Signifikanz (p < 0.05)
scatter_data$Signifikanz <- ifelse(scatter_data$p_value < 0.05, "Signifikant", "Nicht signifikant")

# Scatterplot erstellen
ggplot(scatter_data, aes(x = Variable, y = p_value, color = Signifikanz)) +
  geom_point(size = 3) +
  geom_hline(yintercept = 0.05, linetype = "dashed", color = "red", alpha = 0.5) +
  labs(
    title = "Scatterplot der p-Werte vor Bonferroni-Korrektur",
    subtitle = "Farblich markiert nach Signifikanz (p < 0.05)",
    x = "Variable (x1 bis x50)",
    y = "p-Wert",
    color = "Signifikanz"
  ) +
  scale_color_manual(values = c("Nicht signifikant" = "gray", "Signifikant" = "red")) +
  theme_minimal() +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))

# Scatterplot der P-Werte nach Bonferroni-Korrektur 
# Daten vorbereiten: Variablen (x1 bis x50) und ihre angepassten p-Werte
scatter_data_adjusted <- data.frame(
  Variable = factor(paste0("x", 1:50), levels = paste0("x", 1:50)),  # Als Faktor mit expliziter Reihenfolge
  p_value = adjusted_p_values[, 1]   # Angepasste p-Werte nach Bonferroni-Korrektur
)

# Farbige Markierung nach Signifikanz (p < 0.001, da Bonferroni-Korrektur: 0.05/50 = 0.001)
scatter_data_adjusted$Signifikanz <- ifelse(scatter_data_adjusted$p_value < 0.001, "Signifikant", "Nicht signifikant")

# Scatterplot erstellen
ggplot(scatter_data_adjusted, aes(x = Variable, y = p_value, color = Signifikanz)) +
  geom_point(size = 3) +
  geom_hline(yintercept = 0.001, linetype = "dashed", color = "red", alpha = 0.5) +
  labs(
    title = "Scatterplot der p-Werte nach Bonferroni-Korrektur",
    subtitle = "Farblich markiert nach Signifikanz (p < 0.001)",
    x = "Variable (x1 bis x50)",
    y = "Angepasster p-Wert",
    color = "Signifikanz"
  ) +
  scale_color_manual(values = c("Nicht signifikant" = "gray", "Signifikant" = "red")) +
  theme_minimal() +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))