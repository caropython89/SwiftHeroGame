import Foundation

struct Hero {
    var name: String
    var health: Int
    var gold: Int
}

class DungeonMaster {
    var player: Hero
    
    init(playerName: String) {
        self.player = Hero(name: playerName, health: 100, gold: 0)
    }
    
    func explore() {
        print("\n🏰 \(player.name) camina por el pasillo...")
        let event = Int.random(in: 1...3)
        
        if event == 1 {
            print("💰 ¡Encontraste un cofre! +20 de oro.")
            player.gold += 20
        } else if event == 2 {
            print("👹 ¡Un trasgo te atacó! -15 de vida.")
            player.health -= 15
        } else {
            print("💨 El pasillo está vacío... sigues adelante.")
        }
        
        showStats()
    }
    
    func showStats() {
        print("📊 STATS: ❤️ Vida: \(player.health) | 💰 Oro: \(player.gold)")
    }
}

// --- JUGAR ---
let game = DungeonMaster(playerName: "Carolina")
game.explore()
game.explore()
game.explore()