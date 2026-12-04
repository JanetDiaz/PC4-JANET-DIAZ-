README.md
# Práctica Calificada: Sistematización y Métodos Estadísticos
**Estudiante:** Janet Diaz Isasi | **Docente:** Mag. Elmer Leonidas Landeo Alfaro

## 1. Propósito, datos y reproducibilidad
* **Propósito:** Evaluar la asociación entre las horas semanales de práctica con R y el puntaje obtenido (sobre 20).
* **Datos:** 11 registros simulados almacenados en `datos/practica.csv`. Se excluyó `E11` (`puntaje = NA`), analizándose `n = 10` pares completos.
* **Ejecución:** Clonar el repositorio, abrir el proyecto en RStudio y ejecutar `source("analisis.R")` para generar `resultados/resumen.csv`, `resultados/dispersion.png`, `resultados/correlacion.txt` y `resultados/sesion.txt`.

## 2. Resultados e interpretación estadística
* **Descriptivos (n = 10):** Horas de práctica (Media = 5.50, DE = 3.03); Puntaje (Media = 15.30, DE = 2.75).
* **Correlación de Pearson (alfa = 0.05):** r = 0.9615, IC 95% [0.8414, 0.9910], t = 9.90, gl = 8, p = 9.01e-06 (< 0.05).
* **Conclusión:** Existe una correlación lineal positiva y muy fuerte, estadísticamente significativa. Dado el tamaño muestral pequeño (n = 10) y el diseño simulado sin control de variables externas, se confirma asociación pero no causalidad directa.

## 3. Respuesta individual (Bloque E)
1. **Reproducibilidad (mismos datos vs. datos nuevos):** Con los mismos datos se logra conservando intacto `datos/practica.csv`, usando rutas relativas en `analisis.R`, documentando la exclusión de `NA` y registrando el entorno con `sessionInfo()`. Con datos nuevos se debe mantener exactamente el mismo formato CSV y nombres de columnas (`id`, `horas`, `puntaje`) y volver a ejecutar `source("analisis.R")`.
2. **Commit vs. Pull Request y revisión:** Un *commit* guarda cambios puntuales en una rama, mientras que un *pull request* solicita revisar e integrar esos cambios a `main`. La revisión en el PR permite auditar el código antes de fusionarlo para detectar rutas absolutas, archivos faltantes o errores que rompan la reproducibilidad.
