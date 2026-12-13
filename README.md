# Determinantes del salario con datos de panel (Stata)
**Wage determinants with panel data: pooled OLS, fixed effects and random effects in Stata**

Autor: Junot Cacoq · Doctor en Ingeniería Matemática (UC3M)

## Pregunta
¿Cuánto aumenta el salario con la experiencia laboral y la antigüedad en la empresa, una vez que controlamos por las características no observadas de cada trabajadora?

## Datos
`nlswork`: National Longitudinal Survey of Young Women (EE. UU.), 1968-1988, unas 4.700 mujeres y 28.500 observaciones. Es un dataset público de Stata y se descarga con `webuse nlswork`, así que el repositorio no incluye datos.

## Métodos
| Paso | Archivo | Qué hace |
|---|---|---|
| 1 | `01_datos.do` | Descarga, declara el panel (`xtset`) y crea variables |
| 2 | `02_descriptivos.do` | Estadística descriptiva, estructura del panel (`xtdescribe`, `xtsum`) |
| 3 | `03_modelos.do` | MCO agrupado, efectos fijos, efectos aleatorios, efectos fijos bidireccionales, errores agrupados por individuo, test de Hausman |
| 4 | `04_graficos.do` | Perfil salario-experiencia y gráfico de coeficientes |

## Cómo reproducirlo
```stata
cd "C:\\stata-panel-salario"
do 00_master.do
```
Requiere Stata 15 o superior y conexión a internet (para `webuse` y para instalar `estout` y `coefplot` desde SSC). Los resultados se guardan en `output/`.

## Resultados
Muestra: 19.005 observaciones de 4.132 mujeres (4,6 años de media por persona). Errores agrupados por individuo.

| | MCO | Ef. aleatorios | Ef. fijos | EF + año |
|---|---|---|---|---|
| Experiencia (años) | 0.0168*** | 0.0148*** | 0.0136*** | 0.0465*** |
| Antigüedad (años) | 0.0437*** | 0.0368*** | 0.0334*** | 0.0283*** |
| Antigüedad² | -0.0019*** | -0.0018*** | -0.0017*** | -0.0015*** |
| Sindicada | 0.1416*** | 0.1090*** | 0.0934*** | 0.0925*** |
| Zona no metropolitana | -0.1843*** | -0.1441*** | -0.0968*** | -0.0912*** |
| Sur | -0.0880*** | -0.0818*** | -0.0642*** | -0.0630*** |
| Escolaridad (años) | 0.0642*** | 0.0666*** | (absorbida) | (absorbida) |
| R² within | | 0.159 | 0.160 | 0.169 |

\*\*\* p < 0.01. Variable dependiente: log(salario por hora).

**Lecturas principales**
1. **Hausman: χ²(7) = 170.94, p < 0.001.** Se rechaza efectos aleatorios: la heterogeneidad individual no observada está correlacionada con los regresores, así que el estimador preferido es el de **efectos fijos**.
2. **La prima sindical se reduce a menos de dos tercios** al controlar por efectos individuales: del 15.2 % (MCO, exp(0.1416)−1) al 9.8 % (EF). Parte de la prima de MCO refleja qué trabajadoras se sindican, no el efecto del sindicato.
3. **Antigüedad con rendimientos decrecientes:** el primer año en la empresa sube el salario un 3.3 % (EF) y el efecto se anula hacia los 10 años (0.0334 / (2·0.00168) ≈ 9.9).
4. **La penalización rural cae casi a la mitad** (de −18.4 a −9.7 puntos log), lo que sugiere selección de trabajadoras en zonas urbanas.
5. Al añadir efectos de año, el coeficiente de experiencia cambia mucho (0.014 → 0.047): sin efectos de año, la experiencia recoge en parte la tendencia temporal de los salarios reales, que es negativa en el periodo.

### Gráficos

**Perfil salario-experiencia (efectos fijos)**

![Perfil salario-experiencia](perfil_experiencia.png)

**Perfil salario-antigüedad (efectos fijos)**

![Perfil salario-antigüedad](perfil_antiguedad.png)

**Coeficientes según el estimador**: la prima sindical y la penalización rural se reducen al controlar por la persona.

![Coeficientes según el estimador](Graph.png)

**Distribución del salario según afiliación sindical**

![Distribución del salario según sindicato](densidad_sindicato.png)

**Efectos de año** (diferencia respecto a 1970)

![Efectos de año](efectos_anio.png)

## Qué demuestra este proyecto
Manejo de datos de panel en Stata (`xtset`, `xtreg`, `hausman`, `vce(cluster)`), interacciones con notación de factores, efectos marginales (`margins`, `marginsplot`) y tablas reproducibles con `esttab`.
