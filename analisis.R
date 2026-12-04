# Practica calificada: correlacion de Pearson
# Ejecutar desde la raiz del proyecto: source("analisis.R")

# 1. Importacion y validacion
ruta <- file.path("datos", "practica.csv")
stopifnot(file.exists(ruta))
datos <- read.csv(ruta, stringsAsFactors = FALSE,
                  na.strings = c("NA", ""), colClasses = c("character", "numeric", "numeric"))
stopifnot(identical(names(datos), c("id", "horas", "puntaje")),
          !anyNA(datos$id), all(nzchar(trimws(datos$id))),
          anyDuplicated(trimws(datos$id)) == 0L,
          is.numeric(datos$horas), is.numeric(datos$puntaje),
          all(is.finite(datos$horas[!is.na(datos$horas)])),
          all(is.finite(datos$puntaje[!is.na(datos$puntaje)])),
          all(datos$horas >= 0, na.rm = TRUE),
          all(datos$puntaje >= 0 & datos$puntaje <= 20, na.rm = TRUE))

# 2. Seleccion de pares completos, sin modificar el CSV original
pares <- complete.cases(datos[, c("horas", "puntaje")])
excluidos <- datos[!pares, , drop = FALSE]
analizados <- datos[pares, , drop = FALSE]
n <- nrow(analizados)
stopifnot(n >= 4L, sd(analizados$horas) > 0, sd(analizados$puntaje) > 0)
cat("Recibidos:", nrow(datos), "\nAnalizados:", n,
    "\nExcluidos:", nrow(excluidos), "\n")
print(excluidos)

# 3. Crear carpeta de salida
salida <- "resultados"
dir.create(salida, showWarnings = FALSE, recursive = TRUE)
stopifnot(dir.exists(salida))

# 4. Estadistica descriptiva sobre los mismos pares
resumen <- data.frame(
  variable = c("horas", "puntaje"), n = n,
  media = c(mean(analizados$horas), mean(analizados$puntaje)),
  desviacion_estandar = c(sd(analizados$horas), sd(analizados$puntaje))
)
print(resumen)
write.csv(resumen, file.path(salida, "resumen.csv"), row.names = FALSE)

# 5. Grafico de dispersion y linea de tendencia descriptiva
dibujar <- function() {
  plot(analizados$horas, analizados$puntaje,
       main = "Horas de practica con R y puntaje",
       xlab = "Horas semanales de practica con R",
       ylab = "Puntaje de evaluacion (0 a 20)",
       pch = 19, col = "steelblue4", cex = 1.3, ylim = c(0, 20))
  abline(lm(puntaje ~ horas, data = analizados), col = "firebrick", lwd = 2)
}
# Cerrar el dispositivo incluso si se produce un error al dibujar.
local({
  png(file.path(salida, "dispersion.png"), width = 1200, height = 900, res = 150)
  tryCatch(dibujar(), finally = dev.off())
})
if (interactive()) dibujar()

# 6. Prueba bilateral de Pearson
alfa <- 0.05
correlacion <- cor.test(analizados$horas, analizados$puntaje,
                        method = "pearson", alternative = "two.sided", conf.level = 0.95)
print(correlacion)
cat("n =", n, "; r =", unname(correlacion$estimate), "\n")

# 7. Exportar informe estadistico y entorno de ejecucion
capture.output({
  cat("CORRELACION DE PEARSON - PRUEBA BILATERAL\n")
  cat("Registros recibidos:", nrow(datos), "\n")
  cat("Registros analizados (n):", n, "\n")
  cat("Registros excluidos:", nrow(excluidos), "\n")
  cat("ID excluidos:", if (nrow(excluidos)) paste(excluidos$id, collapse = ", ") else "Ninguno", "\n")
  print(excluidos)
  cat("\nHipotesis nula: rho = 0\nHipotesis alternativa: rho != 0\n")
  cat("Alfa:", alfa, "\n")
  print(correlacion)
  cat("n =", n, "\nr =", unname(correlacion$estimate), "\n")
  cat("Decision:", if (correlacion$p.value < alfa) "Se rechaza H0" else "No se rechaza H0", "\n")
}, file = file.path(salida, "correlacion.txt"))
capture.output(sessionInfo(), file = file.path(salida, "sesion.txt"))

# 8. Verificar archivos requeridos
archivos <- file.path(salida, c("resumen.csv", "dispersion.png", "correlacion.txt", "sesion.txt"))
stopifnot(all(file.exists(archivos)), all(file.info(archivos)$size > 0))
cat("\nArchivos generados:\n")
print(archivos)

