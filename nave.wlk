import matrix.*
object nave {
    var pasajeros = []

    method cantidadDePasajeros() = pasajeros.size()

    method pasajeroDeMayorVitalidad() {
        var mayor = pasajeros.first()
        pasajeros.forEach({ p =>
            if (p.vitalidad() > mayor.vitalidad()) {
                mayor = p
            }
        })
        return mayor
   }

method estaEquilibrada() {
    var equilibrada = true
    pasajeros.forEach({ p1 =>
        pasajeros.forEach({ p2 =>
            if (p1.vitalidad() > 2 * p2.vitalidad()) {
                equilibrada = false
            }
        })
    })
    return equilibrada
}

method estaElElegido() = pasajeros.any({ p => p.esElElegido() })

method chocar() {
    pasajeros.forEach({ p => p.saltar() })
    pasajeros.clear()
}
method acelerar() {
    pasajeros.filter({ p => !p.esElElegido() }).forEach({ p => p.saltar() })
}

}