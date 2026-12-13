version 15
clear all
set more off
capture which esttab
if _rc ssc install estout, replace
capture which coefplot
if _rc ssc install coefplot, replace
capture mkdir "output"
capture log close
log using "output/registro.log", text replace
do "do/01_datos.do"
do "do/02_descriptivos.do"
do "do/03_modelos.do"
do "do/04_graficos.do"
log close
