
* 02_descriptivos.do - Descripción de los datos
use "output/nlswork_limpio.dta", clear
xtdescribe
xtsum ln_wage ttl_exp tenure union
estpost summarize ln_wage ttl_exp tenure grade union not_smsa south
esttab using "output/tabla_descriptivos.rtf", ///
    cells("mean(fmt(3)) sd(fmt(3)) min max count") ///
    label nonumber noobs replace title("Estadística descriptiva")
