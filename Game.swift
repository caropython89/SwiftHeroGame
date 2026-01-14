import Foundation

struct Hero {
    var name: String
    var health: Int
    var inventory: [String] = [] // MÓDULO 2: Array
}

class DungeonMaster {
    var player: Hero
    // MÓDULO 2: Lista de posibles enemigos en el juego
    let monsters = ["Trasgo", "Orco", "Dragón Bebé", "Esqueleto"]
    
    init(playerName: String) {
        self.player = Hero(name: playerName, health: 100)
    }
    
    func explore() {
        print("\n🏰 \(player.name) explora la mazmorra...")
        let event = Int.random(in: 1...3)
        
        if event == 1 {
            let item = "Poción de Vida"
            player.inventory.append(item) // Añadir al Array
            print("🧪 ¡Encontraste una \(item)! Inventario: \(player.inventory)")
        } else if event == 2 {
            // Seleccionar un enemigo aleatorio del Array de monstruos
            if let monster = monsters.randomElement() {
                print("👹 ¡Un \(monster) aparece! Pierdes 20 de vida.")
                player.health -= 20
            }
        } else {
            print("💨 Solo escuchas el goteo del agua... nada ocurre.")
        }
        
        showStats()
    }
    
    func showStats() {
        print("❤️ Vida: \(player.health) | 🎒 Mochila: \(player.inventory.count) objetos")
    }
}

let game = DungeonMaster(playerName: "Carolina")
game.explore()
game.explore()
game.explore()