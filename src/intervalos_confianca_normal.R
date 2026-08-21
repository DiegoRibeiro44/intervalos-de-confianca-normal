output_dir <- file.path("outputs")
dir.create(output_dir, showWarnings = FALSE, recursive = TRUE)

confidence_levels <- c(0.95, 0.85, 0.70)
x_bar <- 170
n <- 100
sigma <- 15

# Calcula os intervalos teoricos para diferentes niveis de confianca.
confidence_table <- data.frame(
  confidence_level = confidence_levels,
  z_value = qnorm((1 + confidence_levels) / 2, mean = 0, sd = 1)
)
confidence_table$lower_limit <- x_bar - (confidence_table$z_value * (sigma / sqrt(n)))
confidence_table$upper_limit <- x_bar + (confidence_table$z_value * (sigma / sqrt(n)))

write.csv(confidence_table, file.path(output_dir, "confidence_levels.csv"), row.names = FALSE)

set.seed(123)
simulation_n <- 100
simulation_sigma <- sqrt(144)
z_95 <- qnorm(0.975, mean = 0, sd = 1)

# Simula 100 amostras e armazena os limites do intervalo de 95%.
sample_means <- numeric(100)
lower_limits <- numeric(100)
upper_limits <- numeric(100)

for (i in seq_len(100)) {
  sample_values <- rnorm(simulation_n, mean = 100, sd = simulation_sigma)
  sample_means[[i]] <- mean(sample_values)
  lower_limits[[i]] <- sample_means[[i]] - (z_95 * (simulation_sigma / sqrt(simulation_n)))
  upper_limits[[i]] <- sample_means[[i]] + (z_95 * (simulation_sigma / sqrt(simulation_n)))
}

simulation_table <- data.frame(
  sample_id = seq_len(100),
  sample_mean = sample_means,
  lower_limit = lower_limits,
  upper_limit = upper_limits,
  contains_true_mean = lower_limits <= 100 & upper_limits >= 100
)

write.csv(simulation_table, file.path(output_dir, "confidence_intervals_simulation.csv"), row.names = FALSE)

# O grafico destaca quais intervalos cobrem a media verdadeira da populacao.
png(file.path(output_dir, "confidence_intervals_plot.png"), width = 1200, height = 700)
plot(simulation_table$sample_id, simulation_table$sample_mean,
     ylim = range(c(simulation_table$lower_limit, simulation_table$upper_limit)),
     pch = 19, col = ifelse(simulation_table$contains_true_mean, "darkgreen", "firebrick"),
     xlab = "Amostra", ylab = "Intervalo de confianca",
     main = "Intervalos de confianca de 95% para 100 amostras")
segments(simulation_table$sample_id, simulation_table$lower_limit,
         simulation_table$sample_id, simulation_table$upper_limit,
         col = ifelse(simulation_table$contains_true_mean, "darkgreen", "firebrick"))
abline(h = 100, col = "navy", lwd = 2, lty = 2)
dev.off()

message("Arquivos gerados em: ", normalizePath(output_dir, winslash = "/"))
