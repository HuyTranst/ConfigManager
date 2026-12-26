import SwiftUI

@main
struct ConfigManagerApp: App {
    @StateObject private var store = ConfigToolStore()

    var body: some Scene {
        WindowGroup {
            ConfigToolHomeView()
                .environmentObject(store)
                .preferredColorScheme(.light)
        }
    }
}
