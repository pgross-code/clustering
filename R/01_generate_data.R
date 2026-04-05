#Schritt 1 — Rauschen erzeugen:

set.seed(110)

# Anzahl der Beobachtungen -> n=200
n <- 200

# abhängige Variable (Zielvariable) (y mit je 200 Beob.)
y <- rnorm(n)

# 50 unabhängige Variablen mit je 200 Beob.
x <- replicate(50, rnorm(n))

# Datensatz zusammenbauen (Matrix)
data <- data.frame(y, x)

# Variablennamen setzen zum DataFrame
colnames(data) <- c("y", paste0("x", 1:50))

# Daten speichern
write.csv(data, "data/simulated_data.csv", row.names = FALSE)

# Daten anzeigen (hier zeigt es die ersten 6 Werte der )
head(data)
