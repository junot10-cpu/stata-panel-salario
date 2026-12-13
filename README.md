
# Determinantes del salario con datos de panel (Stata)
**Wage determinants with panel data: pooled OLS, fixed effects and random effects in Stata**

Autor: Junot Cacoq · Doctor en Ingeniería Matemática (Universidad Carlos III de Madrid)

## Pregunta
¿Cuánto aumenta el salario con la experiencia laboral y la antigüedad en la empresa, una vez que controlamos por las características no observadas de cada trabajadora?

## Datos
`nlswork`: National Longitudinal Survey of Young Women (EE. UU.), 1968-1988, unas 4.700 mujeres y 28.500 observaciones. Es un dataset público de Stata y se descarga con `webuse nlswork`, así que el repositorio no incluye datos.

## Métodos
| Paso | Archivo | Qué hace |
|---|---|---|
| 1 | `01_datos.do` | Descarga los datos, declara el panel (`xtset`) y prepara las variables |
| 2 | `02_descriptivos.do` | Estadística descriptiva y estructura del panel (`xtdescribe`, `xtsum`) |
| 3 | `03_modelos.do` | MCO agrupado, efectos aleatorios, efectos fijos y efectos fijos con año; errores agrupados por individuo; test de Hausman; efectos marginales |
| 4 | `04_graficos.do` | Comparación gráfica de coeficientes entre estimadores |

## Cómo reproducirlo
```stata
cd "ruta/a/stata-panel-salario"
do 00_master.do
```
Requiere Stata 15 o superior y conexión a internet (para `webuse` y para instalar `estout` y `coefplot` desde SSC). Los resultados se guardan en la carpeta `output/`.

## Resultados
*(Pendiente: se completa tras ejecutar el proyecto.)*

## Qué demuestra este proyecto
Manejo de datos de panel en Stata (`xtset`, `xtreg`, `hausman`, `vce(cluster)`), interacciones con notación de factores, efectos marginales (`margins`, `marginsplot`) y tablas reproducibles con `esttab`.
