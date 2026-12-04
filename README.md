# Horas de práctica con R y rendimiento en estadística

**Universidad Privada San Juan Bautista** · Facultad de Ciencias de la Salud · Tecnología Médica en Laboratorio Clínico y Patológico  
**Asignatura:** Sistematización y Métodos Estadísticos · IV ciclo · 2026-II  
**Docente:** Mag. Elmer Leonidas Landeo Alfaro

**Integrantes:**
- Integrante 1: [nombre completo y usuario de GitHub]
- Integrante 2: [nombre completo y usuario de GitHub]

## 1. Propósito y objetivo

Explorar la asociación lineal entre las horas semanales de práctica con R y el puntaje de una evaluación de estadística, mediante una prueba bilateral de correlación de Pearson con un nivel de significancia de 0,05. El proyecto busca además documentar un procedimiento que pueda repetirse desde un clon nuevo del repositorio mediante R y Git.

## 2. Datos y metodología

La base de datos es simulada y fue proporcionada en la práctica calificada. Incluye 11 registros y se conserva sin modificaciones en `datos/practica.csv`.

| Variable | Descripción |
|---|---|
| `id` | Identificador único del estudiante |
| `horas` | Horas semanales de práctica con R (mayor o igual a cero) |
| `puntaje` | Resultado de la evaluación, de 0 a 20 |

El script importa el CSV mediante una ruta relativa y verifica los nombres de las columnas, la unicidad y ausencia de faltantes en el identificador, el tipo numérico y los rangos de las variables. Selecciona los pares completos, calcula media y desviación estándar muestral, genera un gráfico de dispersión y aplica la prueba bilateral de Pearson. Se utiliza un intervalo de confianza del 95 %.

### Manejo de faltantes

De los 11 registros recibidos, se analizan 10 y se excluye uno (E11, con 6 horas y puntaje `NA`). No se imputa el puntaje ni se elimina el registro del CSV original. Tanto los estadísticos descriptivos como la correlación utilizan los mismos 10 pares completos.

## 3. Resultados esperados

Valores calculados a partir de la base simulada. Deben confirmarse ejecutando el script en RStudio.

| Variable | n | Media | Desviación estándar muestral |
|---|---:|---:|---:|
| Horas | 10 | 5,50 | 3,0277 |
| Puntaje | 10 | 15,30 | 2,7508 |

### Gráfico de dispersión

El archivo `resultados/dispersion.png` se genera al ejecutar el análisis. La nube de puntos presenta una tendencia ascendente, aproximadamente lineal y sin un punto claramente aislado. La recta superpuesta es una ayuda descriptiva para visualizar la tendencia.

### Correlación de Pearson

- H0: la correlación lineal poblacional es cero (ρ = 0).
- H1: la correlación lineal poblacional es distinta de cero (ρ ≠ 0).

| Indicador | Resultado esperado |
|---|---:|
| n | 10 |
| r de Pearson | 0,9405645 |
| Valor p bilateral | 0,0000507978 |
| IC del 95 % | [0,762485; 0,986174] |
| Nivel de significancia | 0,05 |

La asociación lineal observada es positiva y de magnitud muy fuerte (r ≈ 0,941). Los estudiantes con más horas de práctica tienden a presentar puntajes mayores. Como p < 0,05, se rechaza H0 bajo los supuestos de la prueba. El intervalo de confianza es positivo y no incluye cero. No obstante, el tamaño reducido de la muestra limita la precisión, y la prueba supone observaciones independientes y condiciones distribucionales apropiadas para la inferencia. Dado el carácter simulado de los datos y el alcance asociativo del diseño, no se puede afirmar causalidad ni generalizar a estudiantes reales.

## 4. Estructura del repositorio

```text
practica_pearson/
├── practica_pearson.Rproj
├── analisis.R
├── README.md
├── .gitignore
├── datos/
│   └── practica.csv
└── resultados/       (generada automáticamente; excluida de Git)
    ├── resumen.csv
    ├── dispersion.png
    ├── correlacion.txt
    └── sesion.txt
```

El directorio de resultados y los archivos locales de RStudio se excluyen mediante `.gitignore`. El proyecto `.Rproj`, el script y los datos originales sí deben versionarse. Las evidencias reales pueden guardarse en `evidencias/` e incluirse en este README.

## 5. Requisitos y pasos para reproducir

Se requiere R (se recomienda 4.x), RStudio para abrir el proyecto y Git para clonarlo. No hay dependencias de paquetes externos: se usan las funciones incluidas en R. Es necesario contar con acceso autorizado al repositorio privado.

1. Clonar la rama `main` desde GitHub, en una carpeta nueva.
2. Abrir `practica_pearson.Rproj` en RStudio y comprobar que el proyecto es el directorio de trabajo (`getwd()`).
3. Reiniciar R (Session > Restart R), sin restaurar espacios de trabajo previos.
4. En Console, ejecutar `source("analisis.R")`.
5. Comprobar que se generan los cuatro archivos con `list.files("resultados")` y que n = 10 y r ≈ 0,9405645.
6. En Terminal, ejecutar `git rev-parse HEAD` y registrar el hash exacto. El archivo `resultados/sesion.txt` documenta la versión de R, plataforma y paquetes de la sesión real.

## 6. Verificación de Git y reproducción por integrante

Completar con evidencias obtenidas realmente; estos campos no constituyen una verificación.

| Verificación | Integrante 1 | Integrante 2 |
|---|---|---|
| Nombre | [completar] | [completar] |
| Git activado en Tools > Global Options > Git/SVN | [cómo se verificó] | [cómo se verificó] |
| Resultado de `git --version` | [completar] | [completar] |
| Rama de trabajo | analisis | documentacion |
| Captura del panel Git y rama activa | [ruta o enlace] | [ruta o enlace] |
| Fecha de prueba desde clon nuevo y sesión limpia | [completar] | [completar] |
| Hash completo del commit ejecutado en main | [completar] | [completar] |
| n y r obtenidos realmente | [completar] | [completar] |
| Cuatro archivos regenerados | [completar] | [completar] |

**Hash del commit final entregado:** [registrar en la entrega externa después del último commit; si difiere del ejecutado, informar ambos hashes]. Un commit no puede contener su propio hash definitivo.

## 7. Colaboración mediante GitHub

| Elemento | Rama analisis | Rama documentacion |
|---|---|---|
| Autor | [completar] | [completar] |
| Enlace al pull request hacia main | [completar] | [completar] |
| Revisor (otro integrante) | [completar] | [completar] |
| Observación técnica real | [completar] | [completar] |
| Acción realizada y respuesta | [completar] | [completar] |
| Integración en main | [completar] | [completar] |

## 9. Conclusión

Los datos simulados muestran una asociación lineal positiva muy fuerte y estadísticamente significativa entre las horas semanales de práctica con R y el puntaje de estadística. La conservación del CSV, el uso de rutas relativas y la generación automática de resultados permiten diseñar un procedimiento reproducible, cuya ejecución debe verificarse en un clon nuevo. Los resultados no demuestran una relación causal.
