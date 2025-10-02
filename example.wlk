object pepita {
  var energy = 100
  var position = game.center()

  method energy() = energy

  method fly(minutes) {
    energy = energy - minutes * 3
  }
  method eat(algo){
    energy =  algo.calorias() + energy
  }
  method bajar(){
    position = position.down(1)
  }


  method position() = position
  method image() = "pepita.png"
  method position(nueva){
    if (nueva.x() == 8)
      position = nueva.up(2)
    else
      position = nueva

  }
}

object inventado{
  method *(algo) = algo * 67

  method calorias() = 67

  method position() = manzana.position().up(2)
  method image() = "guido.png"

 // method mover() {
 // game.say(self, "soy el inventado")
 // }

}

object manzana {
  method calorias() = 50

  method image() = "lata_naranja.png"
  method position() = game.origin()

  method mover() {
    game.say(self, "MANZANA")
  }
}


object entrenador {
  var atento = false
  method entrenar(accion){
    if (atento )
       accion.apply(pepita)
  }
}