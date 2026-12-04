if (!dir.exists("resultados")) dir.create("resultados")
datos <- read.csv("datos/practica.csv", stringsAsFactors = FALSE)
stopifnot(all(c("id", "horas", "puntaje") %in% names(datos)))
stopifnot(length(unique(datos$id)) == nrow(datos))
stopifnot(all(datos$horas >= 0, na.rm = TRUE))
stopifnot(all(datos$puntaje >= 0 & datos$puntaje <= 20, na.rm = TRUE))

total_recibidos <- nrow(datos)
excluidos <- datos[!complete.cases(datos), "id"]
datos_completos <- na.omit(datos)
total_analizados <- nrow(datos_completos)

resumen <- data.frame(
  variable = c("horas", "puntaje"),
  n = c(total_analizados, total_analizados),
  media = c(mean(datos_completos$horas), mean(datos_completos$puntaje)),
  desviacion_estandar = c(sd(datos_completos$horas), sd(datos_completos$puntaje))
)
write.csv(resumen, "resultados/resumen.csv", row.names = FALSE)

prueba <- cor.test(datos_completos$horas, datos_completos$puntaje, method = "pearson")
sink("resultados/correlacion.txt")
cat("Recibidos:", total_recibidos, "| Analizados:", total_analizados, "| Excluido:", excluidos, "\n\n")
print(prueba)
sink()

png("resultados/dispersion.png", width = 800, height = 600, res = 120)
plot(datos_completos$horas, datos_completos$puntaje,
     main = "Horas de práctica con R vs Puntaje obtenido",
     xlab = "Horas semanales de práctica con R", ylab = "Puntaje (sobre 20)",
     pch = 19, col = "#1f77b4", cex = 1.3, xlim = c(0, 11), ylim = c(10, 20))
abline(lm(puntaje ~ horas, data = datos_completos), col = "#d62728", lwd = 2, lty = 2)
grid()
dev.off()

sink("resultados/sesion.txt")
sessionInfo()
sink()
