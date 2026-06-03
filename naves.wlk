class Nave{
	var property velocidad = 0

	method recibirAmenaza() {}

	method propulsar() {
		self._propulsar(20000)
	}

	method prepararParaViajar() {
	  self._propulsar(15000)
	}

	//El punto 2 y 3 al ser parecido, refactorizamos el código, es la convencion para sea privado. (Interno) Que no se expongapor afuera
	method _propulsar(_velocidad) {
	  velocidad = (velocidad + _velocidad).min(300000) // Es mejor que un if, ademas si es maximo se usa min. Si es el minimo se usa max
	}

	method encontrarEnemigo() {
	  self.recibirAmenaza() // Todas las clases lo entienden, con los efectos particulares de cada nave
	  self.propulsar()
	}
}

// Herencia
class NaveDeCarga inherits Nave {

	var property carga = 0

	method sobrecargada() = carga > 100000

	method excedidaDeVelocidad() = velocidad > 100000

	override method recibirAmenaza() {
		carga = 0
	}

}

class NaveDePasajeros inherits Nave {

	var property alarma = false
	const cantidadDePasajeros = 0

	method tripulacion() = cantidadDePasajeros + 4

	method velocidadMaximaLegal() = 300000 / self.tripulacion() - if (cantidadDePasajeros > 100) 200 else 0

	method estaEnPeligro() = velocidad > self.velocidadMaximaLegal() or alarma

	override method recibirAmenaza() {
		alarma = true
	}

}

class NaveDeCombate inherits Nave{

	var property modo = reposo
	const property mensajesEmitidos = []

	method emitirMensaje(mensaje) {
		mensajesEmitidos.add(mensaje)
	}
	
	method ultimoMensaje() = mensajesEmitidos.last()

	method estaInvisible() = velocidad < 10000 and modo.invisible()

	override method recibirAmenaza() {
		modo.recibirAmenaza(self)
	}

	override method prepararParaViajar() {
	  super()
	  modo.prepararParaViajar(self) // NO USAR IF, usar los estados. Y que dependa de ellos
	}

}
//Esta hereda de Nave de carga
class NaveDeResiduos inherits NaveDeCarga {

	method sellarAlVacio() {
	  velocidad = 0
	}
	override method recibirAmenaza() {
		self.sellarAlVacio()
	}

	override method prepararParaViajar() {
	  self.sellarAlVacio()
	  //ejecutar el codigo heredado, para que no sea infinito si hago self.prepararParaViajar() ya que va a volver
	  super()  // Ejecuta self._propulsar(15000) de prepararPara viajar de la herencia. Ya que primero lo busca de naveDeCarga, como no esta lo va a buscar de Nave. Y lo ejecuta
	}
}

object reposo {

	method invisible() = false

	method recibirAmenaza(nave) {
		nave.emitirMensaje("¡RETIRADA!")
	}
	
	method prepararParaViajar(nave) {
	  nave.emitirMensaje("Saliendo en mision")
	}
}

object ataque {

	method invisible() = true

	method recibirAmenaza(nave) {
		nave.emitirMensaje("Enemigo encontrado")
	}

	method prepararParaViajar(nave) {
	  nave.emitirMensaje("Volviendo a la base")
	}

}

	/*Un ejemplo de super con parametros: Tengo que ponerlo tambien
	override method _propulsar(_velocidad){
		super(_velocidad)
	}
	alternativas:
	super(_velocidad /2 ) 
	super(_velocidad * 2 ) 
	*/
