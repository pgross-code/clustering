# Schritt 4 — Bonferroni-Korrektur anwenden

# p-Werte aus Script 02_run_regression laden
p_values <- read.csv("results/tables/p_values.csv")

# Anwendung Bonferroni-Korrektur
adjusted_p_values <- p.adjust(p_values[, 1], method = "bonferroni")

class(adjusted_p_values)
str(adjusted_p_values)

# Signifikante Variablen nach Korrektur identifizieren
adjusted_significant_vars <- which(adjusted_p_values < 0.05)

# Ergebnisse ausgeben
print("Signifikante Variablen vor Bonferroni-Korrektur:")
significant_vars <- which(p_values[, 1] < 0.05)
print(significant_vars)

print("Signifikante Variablen nach Bonferroni-Korrektur:")
print(adjusted_significant_vars)

# 5. Angepasste p-Werte speichern
#write.csv(adjusted_p_values, "results/tables/adjusted_p_values.csv", row.names = FALSE)
write.csv(data.frame(p_value = adjusted_p_values), "results/tables/adjusted_p_values.csv", row.names = FALSE)