object neo {
    method esElElegido()= true
    var energia = 100
    method saltar() {
        energia = energia % 2
    }

    method vitalidad() {
        energia = energia * 0.10
    }


}

object morfeo {
    method esElElegido() = false
    var vitalidad = 8
    var estacansado = false

    method saltar() {
        estacansado = !estacansado
        vitalidad = vitalidad - 1
    }
}