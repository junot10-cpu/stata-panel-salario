
* 01_datos.do - Carga y preparación del panel
webuse nlswork, clear
xtset idcode year
label variable ln_wage  "Log(salario por hora)"
label variable ttl_exp  "Experiencia laboral total (años)"
label variable tenure   "Antigüedad en el empleo (años)"
label variable grade    "Años de escolaridad"
label variable union    "Sindicada (1 = sí)"
label variable not_smsa "Zona no metropolitana"
label variable south    "Vive en el Sur"
mark muestra
markout muestra ln_wage ttl_exp tenure grade union not_smsa south race
keep if muestra
drop muestra
compress
save "output/nlswork_limpio.dta", replace
