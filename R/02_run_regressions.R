#Schritt 2 — p-Hacking: 50 einfache Regressionen durchführen und Variablen suchen die zufällig p-Wert unter 0.05 haben
library(GGally)
library(stargazer) # Nutzen für weiter unten. Zur Ausgabe der Ergebnisse

# Daten laden
data <- read.csv("data/simulated_data.csv")

models <- list() # 50 Regressionen als Liste (models[[i]] für y ~ xi) – effiziente Analyse und Ausgabe ohne manuelle Benennung.
                 # Mit einer Liste können alle Modelle in einer Schleife durchlaufen, analysiert oder ausgeben werden, ohne jeden Modellnamen manuell angeben zu müssen (siehe Variante Alex alt).

p_values <- numeric(50)

#Da ich die 50 Regressionen durchführen  will
for(i in 1:50){
  model <- lm(as.formula(paste("y ~ x", i, sep="")), data = data) # Erstellt ein Lin. Reg.modell lm() 
                                                                  # y (Zielvariable )  ~ xn (Prädiktor) --> y in Abhängigkeit von xn
                                                                  # Das Modell untersucht, ob und wie stark x1 die Variable y beeinflusst.
                                                                  # `as.formula()` wandelt Zeichenketten in R-Formelobjekte für Modellfunktionen wie `lm()` um.
  models[[i]] <- model # Aktuelles model wird der Liste zugewiesen
  p_values[i] <- summary(model)$coefficients[2, 4] #  p-Wert wird gesammelt, um später signifikante Variablen zu identifizieren (z. B. p_values < 0.05).
}

models
# Info: Der p-Wert in der linearen Regression prüft, ob die unabhängige Variable (Prädiktor) einen signifikanten Einfluss auf die abhängige Variable hat. Ein Wert 
# (bei 5% Signifikanzniveau) bedeutet, dass der Koeffizient signifikant von null verschieden ist, was einen signifikanten Zusammenhang belegt. 

significant_vars <- which(p_values < 0.05)
significant_vars

write.csv(p_values, "results/tables/p_values.csv", row.names = FALSE)

# Ziel: Visualisierung und Ausgabe der Regressionsergebnisse.

# Daten und p-werte laden
data <- read.csv("data/simulated_data.csv")

# Ergebnisse ausgeben
stargazer(models[1:10], type = "text")
stargazer(models[10:20], type = "text")
stargazer(models[20:30], type = "text")
stargazer(models[30:40], type = "text")
stargazer(models[40:50], type = "text")

# Ergebnisse ausgeben
significant_models <- models[which(p_values < 0.05)]
stargazer(significant_models, type = "text") # Hier nur einer, z.B. x4
