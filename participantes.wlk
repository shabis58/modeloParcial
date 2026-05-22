import pruebas.*

object francoMilazzo {
  var puntosDeFama = 0
  const property sabeSimularLlanto = true
  
  method bonusPorPruebaPeligrosa(unaPrueba) {
    if (unaPrueba.esPeligrosa()) {
      return unaPrueba.puntosDeFamaQueOtorga() * 2
    } else {
      return unaPrueba.puntosDeFamaQueOtorga()
    }
  }
  
  method realizarPrueba(unaPrueba) {
    puntosDeFama += unaPrueba.puntosDeFamaQueOtorga()
  }
  
  method esFeliz() = puntosDeFama >= 40
}

object tamazaki {
  var puntosDeFama = 5
  const property sabeSimularLlanto = false
  var cantPruebasRealizadas = 0
  var realizoPruebasPeligrosas = false
  
  method bonusPorPruebaPeligrosa(unaPrueba) {
    if (unaPrueba.esPeligrosa()) {
      realizoPruebasPeligrosas = true
      return unaPrueba.puntosDeFamaQueOtorga() + 3
    } else {
      return unaPrueba.puntosDeFamaQueOtorga()
    }
  }
  
  method puedeRealizarPrueba(unaPrueba) = unaPrueba.esFisica()
  
  method realizarPrueba(unaPrueba) {
    if (self.puedeRealizarPrueba(unaPrueba) && (cantPruebasRealizadas < 5)) {
      puntosDeFama += self.bonusPorPruebaPeligrosa(unaPrueba)
      cantPruebasRealizadas += 1
    }
  }
  
  method esFeliz() = realizoPruebasPeligrosas
}

object douglasJones {
  var puntosDeFama = 10
  var sabeSimularLlanto = false
  const property esFeliz = true
  
  method puedeRealizarPrueba(unaPrueba) = !unaPrueba.esPeligrosa()
  
  method realizarPrueba(unaPrueba) {
    puntosDeFama += unaPrueba.puntosDeFamaQueOtorga()
  }
  
  method aprenderASimularLlanto() {
    sabeSimularLlanto = true
  }
}