object tom {
    var energia = 50
    var ultimoRaton = nibbles
    var ultimaDistancia = 0

    method queRatonComio() = ultimoRaton

    method distanciaRecorrida() = ultimaDistancia

    method correr(metros) {
      energia -= self.enegiaGastadaPorMetro(metros)
      ultimaDistancia = metros
    }
    method enegiaGastadaPorMetro(metros){
      return metros / 2 
    }

    method comerRaton(raton){
        energia += 12 + raton.peso()
        ultimoRaton = raton
    }

    method energia() = energia

    method velocidadMaxima() = 5 + self.energia()/10

    method puedeCazarlo(metros) {
        return self.energia() > self.enegiaGastadaPorMetro(metros)
    }

    method cazarA(raton, distancia) {
        if(self.puedeCazarlo(distancia)) self.comerRaton(raton)
    } 
}   

//ratones

object jerry {

    var edad = 2

    method edad() = edad

    method cumpleAños(respuesta) { 
      if(respuesta) edad += 1 
    }

    method peso() = self.edad()*20
}

object nibbles {

    method peso() = 35
}

// Inventar otro ratón

object cerebro {
    var inteligencia = 5

    method aumentarInteligencia(cantidad){
        inteligencia = inteligencia + cantidad
    } 

    method inteligencia() = inteligencia

    method peso() = 20 + self.inteligencia() 
}   