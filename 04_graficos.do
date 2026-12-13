* 04_graficos.do - Comparación de coeficientes
coefplot (mco, label("MCO")) (re, label("Ef. aleatorios")) (fe, label("Ef. fijos")), ///
    keep(union not_smsa south) xline(0) ///
    title("Coeficientes según el estimador") xtitle("Efecto sobre log(salario)")
graph export "output/coeficientes.png", replace width(1600)
