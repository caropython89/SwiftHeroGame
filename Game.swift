import Foundation

struct Hero {
    var name: String
    var health: Int
    var inventory: [String] = []
}

class DungeonMaster {
    var player: Hero
    
    init(playerName: String) {
        self.player = Hero(name: playerName, health: 100)
    }
    
    // Función
    func usarPocion() {
        // 1. Verificamos si hay pociones (True o False)
        if player.inventory.contains("Poción de Vida") {
            
            // Reto: Suma salud al jugador (ejemplo: +20)
            player.health += +20
            
            print("🧪 ¡\(player.name) usó una poción! Ahora su salud es \(player.health)")
            
            // Quitamos la poción usada de la mochila
            if let index = player.inventory.firstIndex(of: "Poción de Vida") {
                player.inventory.remove(at: index)
            }
        } else {
            print("⚠️ ¡No tienes pociones en la mochila!")
        }
    }
}

let game = DungeonMaster(playerName: "Carolina")

// Simulamos que encuentras una poción
game.player.inventory.append("Poción de Vida")

// LLAMADA AL EJERCICIO:
game.usarPocion()