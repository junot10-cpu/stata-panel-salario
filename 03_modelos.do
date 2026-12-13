* 03_modelos.do - MCO agrupado, efectos fijos y aleatorios
use "output/nlswork_limpio.dta", clear
eststo clear
local x c.ttl_exp##c.ttl_exp c.tenure##c.tenure union not_smsa south

eststo mco: regress ln_wage `x' grade i.race, vce(cluster idcode)
eststo re:  xtreg ln_wage `x' grade i.race, re vce(cluster idcode)
eststo fe:  xtreg ln_wage `x', fe vce(cluster idcode)
eststo fe2: xtreg ln_wage `x' i.year, fe vce(cluster idcode)
testparm i.year

esttab mco re fe fe2 using "output/tabla_modelos.rtf", ///
    b(4) se(4) star(* 0.10 ** 0.05 *** 0.01) ///
    keep(ttl_exp c.ttl_exp#c.ttl_exp tenure c.tenure#c.tenure union not_smsa south grade) ///
    mtitles("MCO" "Ef. aleatorios" "Ef. fijos" "EF + año") ///
    stats(N N_g r2_w, labels("Observaciones" "Individuos" "R2 within")) ///
    label replace title("Determinantes del log(salario)")

quietly xtreg ln_wage `x', fe
estimates store fe_h
quietly xtreg ln_wage `x' grade i.race, re
estimates store re_h
hausman fe_h re_h, sigmamore

estimates restore fe
margins, dydx(ttl_exp tenure)
margins, at(ttl_exp=(0(2)24))
marginsplot, recast(line) recastci(rarea) ///
    title("Perfil salario-experiencia (efectos fijos)") ///
    ytitle("Log(salario) predicho") xtitle("Experiencia (años)")
graph export "output/perfil_experiencia.png", replace width(1600)
