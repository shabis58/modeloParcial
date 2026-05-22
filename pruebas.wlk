import participantes.*

object supervivenciaExtrema {
  var property hayAnimales = false
  var property esFisica = true
  var property esPeligrosa = hayAnimales
  
  method puntosDeFamaQueOtorga() {
    if (hayAnimales) {
      return 15
    } else {
      return 8
    }
  }
  
  method agregarAnimal() {
    hayAnimales = true
  }
  
  method sacarAnimal() {
    hayAnimales = false
  }
}

object entrevistaTelevisiva {
  const property esPeligrosa = false
  var property esFisica = true
  const property participantes = [francoMilazzo, tamazaki, douglasJones]
  
  method puntosDeFamaQueOtorga() {
    if (participantes.sabeSimularLlanto()) {
      return 12
    } else {
      return 5
    }
  }
}

object escapeTactico {
  const property esPeligrosa = true
  var property esFisica = true
  var puntosQueOtorga = 10
  
  method puntosDeFamaQueOtorga() = puntosQueOtorga
  
  method seRealizoPrueba() {
    puntosQueOtorga = (puntosQueOtorga + 2).min(18)
  }
}