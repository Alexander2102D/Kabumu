#esto hace que el personaje sea aleatorio para cada jugador 
#y que no se repita x personaje

extends Node
#lista de personajes y escenas
export(Array, PackedScene) var lista_personajes
func _ready() -> void:
    randomize()
    asignar_personajes()
func asignar_personajes() -> void:
    var personajes_disponibles = lista_personajes.duplicate()
    personajes_disponibles.shuffle()
    for i in range(8):
        var nombre_nodo = "Jugador" + str(i + 1)
        var jugador = get_node(nombre_nodo)
        var personaje_seleccionado = personajes_disponibles[i].instance()
        jugador.add_child(personaje_seleccionado)
        print("Jugador " + str(i+1) + " ha recibido a : " + personaje_seleccionado.name)