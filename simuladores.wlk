import participantes.*
import pruebas.*

object santos {
  var property participantes = [francoMilazzo, tamazaki, douglasJones]
  var property pruebas = [
    supervivenciaExtrema,
    entrevistaTelevisiva,
    escapeTactico
  ]
  
  method agregarParticipante(nuevoParticipante) {
    participantes.add(nuevoParticipante)
  }
  
  method sacarParticipante(unParticipante) {
    participantes.remove(unParticipante)
  }
  
  method agregarPrueba(nuevaPrueba) {
    pruebas.add(nuevaPrueba)
  }
  
  method sacarPrueba(unaPrueba) {
    pruebas.remove(unaPrueba)
  }
  
  method participanteRealizaPrueba(participante, unaPrueba) {
    if (participante.puedeRealizarPrueba(unaPrueba))
      participante.realizarPrueba(unaPrueba)
  }
}

object medina {
  method participanteConMasFama() = santos.participantes().max(
    { p => p.fama() }
  )
  
  method famaDe(participante) = participante.fama()
  
  method promedioFama() {
    const lista = santos.participantes()
    return lista.sum({ p => p.fama() }) / lista.size()
  }
  
  method sumaPuntosParticipante(participante) = santos.pruebas().sum(
    { pr => pr.puntosQueDa(participante) }
  )
  
  method pruebasQueRealizaPuede(participante) = santos.pruebas().filter(
    { pr => participante.puedeRealizarPrueba(pr) }
  )
  
  method todosPuedenRealizarAlMenosUna() = santos.participantes().all(
    { p => santos.pruebas().any({ pr => p.puedeRealizarPrueba(pr) }) }
  )
  
  method cantidadFelices() = santos.participantes().count({ p => p.esFeliz() })
}

object ravenna {
  method ensenarLlanto(participante) {
    if (participante.puedeAprenderLlanto()) participante.aprenderLlanto()
  }
}

object lamponne {
  method hacerPeligrosa(prueba) {
    if (prueba == supervivenciaExtrema) supervivenciaExtrema.agregarAnimal()
  }
}