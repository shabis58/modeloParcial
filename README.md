# Parcial 1 - Comisiones 3 y 5 
## Programación con Objetos 1 UNAHUR - 2026C1

- APELLIDO, NOMBRE: 
- DNI: 
- COMISIÓN: 

## Criterio de evaluación

Se evaluará su solución prestando especial atención a:
- **Pautas obligatorias** (descritas abajo) correctamente cumplidas.
- **Entendimiento y correcta aplicación de los conceptos vistos en la cursada**: Objeto, mensaje, polimorfismo, colecciones, bloques, referencias y tests unitarios.
- **Correcto uso de recursos del lenguaje**, como el atajo 'property' y los métodos predefinidos disponibles para los distintos tipos de objetos.
- **Prolijidad y legibilidad** del código presentado.

## Pautas obligatorias para la entrega
Utilizaremos un sistema de 4 'checkpoints', a saber:
- **Checkpoint 1**: Push inicial. Clonar el repositorio remoto, modificar este archivo en la parte superior completando APELLIDO, NOMBRE, DNI y COMISIÓN con sus datos, y hacer un primer push.
- **Checkpoint 2**: Push a las 19hs.
- **Checkpoint 3**: Push a las 20hs.
- **Checkpoint 4**: Push final de entrega al terminar.

*Este es el mínimo requerido, pero puede (y es recomendable) hacer más pushes para estar cubiert@ ante cualquier imprevisto. El último push es lo que se corrige.*

## Estructura de archivos obligatoria

- Archivo participantes.wlk
- Archivo pruebas.wlk
- Archivo simuladores.wlk
- Archivo testSimuladores.wtest

## “El Último Héroe”

## Contexto
El equipo de Los Simuladores organiza un falso reality show de supervivencia para engañar al estafador Franco Milazzo, obsesionado con la fama y las películas de acción.
El programa, llamado “El Último Héroe”, enfrenta participantes en distintas pruebas televisivas donde acumulan puntos de fama.
En este modelo nos interesa representar:
las pruebas del reality,
los participantes,
y a los simuladores que administran el operativo.
Todos los participantes comienzan con 0 puntos de fama.
Los participantes nunca realizan pruebas por sí mismos: siempre es el operativo a través de Santos que es quien organiza y administra las participaciones.
De cada prueba se conoce: 
- los puntos de fama que otorga,
- si es peligrosa,
- y si es física.

En este modelo se conocen actualmente tres tipos de prueba, pero la solución debe diseñarse de manera extensible, permitiendo incorporar nuevas variantes en el futuro sin necesidad de modificar el código existente.

## Pruebas
### 🌴 Supervivencia extrema
Otorga 15 puntos de fama si incluye animales salvajes, si no 8. Inicialmente no hay animales, pero se pueden agregar y quitar en cualquier momento. 

Características:
- Es una prueba física.
- Es peligrosa únicamente cuando hay animales salvajes.

### 🎤 Entrevista televisiva
Otorga 12 puntos de fama si el participante sabe simular un llanto, si no lo sabe otorga 5.

Características:
- No es una prueba física.
- Nunca es peligrosa.

### 🚁 Escape táctico
Inicialmente otorga 10 puntos de fama. Después que un participante la realiza, aumenta en 2 puntos su recompensa, hasta un máximo de 18.

Características:
- Es prueba física.
- Siempre es peligrosa.

## 👥 Participantes

### 💪 Franco Milazzo
Comienza con 0 puntos de fama.
Puede realizar cualquier prueba todas las veces que sea necesario: 
- si la prueba es peligrosa, obtiene el doble de puntos.
- Sabe siempre simular el llanto. 
- Se considera feliz si tiene al menos 40 puntos de fama.

### 🥋 Tamazaki
Comienza con 5 puntos de fama.
Puede realizar únicamente pruebas físicas y hasta un total de 4 pruebas:
- obtiene 3 puntos extra en pruebas peligrosas.
- No sabe simular el llanto ni puede aprenderlo.
- Se considera feliz si realizó al menos una prueba peligrosa.

### 🎭 Douglas Jones
Comienza con 10 puntos de fama.
Puede realizar únicamente pruebas no peligrosas y todas las veces que sea necesario: 
- suma puntos según los que otorga cada prueba.
- Inicialmente no sabe simular el llanto pero lo puede aprender.
- Douglas siempre está feliz.

## 🕶️ Los Simuladores
Los simuladores administran el reality (operativo).

### 🎩 Santos
Coordina y gestiona el operativo. Conoce a todos los participantes y las pruebas disponibles. Se encarga de: 
- agregar y quitar participantes
- agregar y quitar pruebas.
- hacer que un participante intente realizar una prueba. Si no puede, arrojar excepción con el mensaje “El participante no puede realizar la prueba”.
- Hacer que un participante intente realizar todas las pruebas (debe interrumpir la ejecución cuando encuentre una prueba que no puede completar)

### 🚬 Medina
Gestiona la información del operativo, y sabe decir: 
- el participante con mayor puntos de fama,
- los puntos de fama de un participante.
- el promedio de puntos de fama de los participantes,
- la suma de los puntos que otorgarían las pruebas registradas a un participante dado
- lista de las pruebas que un participante puede realizar,
- si todos los participantes pueden realizar al menos una prueba,
- la cantidad de participantes felices.

### 🧠 Ravenna
Especialista en actuación e infiltración, es quién puede enseñar a un participante a simular el llanto y siempre que el participante pueda aprenderlo.

### 🍝 Lamponne
Encargado de la logística, puede hacer que una prueba sea peligrosa si las características de la prueba lo permiten. 

## ✅ Tests mínimos a realizar
- Supervivencia extrema sin animales salvajes otorga 8 puntos.
- Escape táctico aumenta los puntos que otorga luego de cada participación.
- Santos puede hacer que milazzo intente realizar todas las pruebas y Medina informa que queda con 40 puntos.
- Medina sabe decir los puntos que tiene Franco Milazzo luego de obtener el doble de puntos al realizar supervivencia con animales.
- Medina informa que Douglas Jones tiene 22 puntos luego de que Ravenna le enseñe a simular el llanto y este de una entrevista.
- Medina informa que al inicio los participantes tienen un promedio de 5 puntos de fama.
- Medina informa que al inicio solo hay 1 participante feliz, pero luego que milazzo hace las 3 pruebas hay 2 participantes felices.

## ✅ Test opcionales (excepciones)
- Tamazaki no puede realizar más de 4 pruebas.
- Douglas Jones no puede realizar pruebas peligrosas.