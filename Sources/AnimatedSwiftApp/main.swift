import Foundation
import ArgumentParser

struct AnimatedSwiftApp: ParsableCommand {
    static let configuration = CommandConfiguration(
        commandName: "animated-swift-app",
        abstract: "A beautiful animated Swift app with console-based animations",
        version: "1.0.0"
    )
    
    @Flag(name: .shortAndLong, help: "Show welcome animation")
    var welcome = false
    
    @Flag(name: .shortAndLong, help: "Show animation gallery")
    var gallery = false
    
    @Option(name: .shortAndLong, help: "Animation speed (0.1 to 2.0)")
    var speed: Double = 1.0
    
    func run() throws {
        print("🎉 Welcome to Animated Swift App!")
        print(String(repeating: "=", count: 50))
        
        if welcome {
            showWelcomeAnimation()
        }
        
        if gallery {
            showAnimationGallery()
        }
        
        if !welcome && !gallery {
            showMainMenu()
        }
    }
    
    private func showWelcomeAnimation() {
        print("\n✨ Welcome Animation")
        print(String(repeating: "-", count: 30))
        
        let frames = [
            "🌟",
            "✨🌟✨",
            "✨✨🌟✨✨",
            "✨✨✨🌟✨✨✨",
            "✨✨🌟✨✨",
            "✨🌟✨",
            "🌟"
        ]
        
        for frame in frames {
            print("\r\(frame)", terminator: "")
            fflush(stdout)
            Thread.sleep(forTimeInterval: 0.3 / speed)
        }
        print("\n")
    }
    
    private func showAnimationGallery() {
        print("\n🎪 Animation Gallery")
        print(String(repeating: "-", count: 30))
        
        let animations = [
            ("Bounce", "🔴"),
            ("Rotate", "🔄"),
            ("Scale", "📏"),
            ("Slide", "➡️"),
            ("Fade", "💫")
        ]
        
        for (name, emoji) in animations {
            print("\n🎬 \(name) Animation:")
            animate(emoji: emoji, type: name)
        }
    }
    
    private func animate(emoji: String, type: String) {
        let duration = 0.2 / speed
        
        switch type {
        case "Bounce":
            let positions = ["", "⬆️", "⬆️⬆️", "⬆️⬆️⬆️", "⬆️⬆️", "⬆️", ""]
            for pos in positions {
                print("\r\(pos)\(emoji)", terminator: "")
                fflush(stdout)
                Thread.sleep(forTimeInterval: duration)
            }
            
        case "Rotate":
            let rotations = ["🔄", "↗️", "➡️", "↘️", "⬇️", "↙️", "⬅️", "↖️"]
            for _ in 0..<3 {
                for rotation in rotations {
                    print("\r\(rotation) \(emoji)", terminator: "")
                    fflush(stdout)
                    Thread.sleep(forTimeInterval: duration)
                }
            }
            
        case "Scale":
            let scales = ["", "🔍", "🔍🔍", "🔍🔍🔍", "🔍🔍", "🔍", ""]
            for scale in scales {
                print("\r\(scale)\(emoji)", terminator: "")
                fflush(stdout)
                Thread.sleep(forTimeInterval: duration)
            }
            
        case "Slide":
            let positions = ["⬅️", "⬅️⬅️", "⬅️⬅️⬅️", "➡️", "➡️➡️", "➡️➡️➡️"]
            for pos in positions {
                print("\r\(pos)\(emoji)", terminator: "")
                fflush(stdout)
                Thread.sleep(forTimeInterval: duration)
            }
            
        case "Fade":
            let intensities = ["💫", "✨", "🌟", "✨", "💫", ""]
            for intensity in intensities {
                print("\r\(intensity)\(emoji)", terminator: "")
                fflush(stdout)
                Thread.sleep(forTimeInterval: duration)
            }
            
        default:
            break
        }
        print("\n")
    }
    
    private func showMainMenu() {
        print("\n📱 Main Menu")
        print(String(repeating: "-", count: 20))
        print("1. 🎨 Show Welcome Animation")
        print("2. 🎪 Show Animation Gallery")
        print("3. ⚙️  Settings")
        print("4. ❓ Help")
        print("5. 🚪 Exit")
        
        print("\n💡 Tip: Use --welcome or --gallery flags for direct access!")
        print("💡 Example: swift run AnimatedSwiftApp --welcome --speed 1.5")
    }
}

// Run the app
AnimatedSwiftApp.main()
