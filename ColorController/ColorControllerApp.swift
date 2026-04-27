import SwiftUI

@main
struct ColorControllerApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .frame(minWidth: 400, minHeight: 300)
        }
        .windowStyle(.hiddenTitleBar) // 隐藏标题栏
        .windowToolbarStyle(.unified)
    }
}
