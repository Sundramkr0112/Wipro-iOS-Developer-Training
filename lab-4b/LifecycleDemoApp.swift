import SwiftUI

@main
struct LifecycleDemoApp: App {
    @Environment(\.scenePhase) private var scenePhase
    @StateObject private var lifecycleModel = LifecycleViewModel()

    var body: some Scene {
        WindowGroup {
            LifecycleHomeView()
                .environmentObject(lifecycleModel)
                .onChange(of: scenePhase) { phase in
                    switch phase {
                    case .active:
                        print("[Scene] Scene became active")
                        lifecycleModel.refreshIfNeeded()

                    case .inactive:
                        print("[Scene] Scene became inactive")

                    case .background:
                        print("[Scene] Scene entered background")
                        lifecycleModel.saveDraft()

                    @unknown default:
                        print("[Scene] Unknown scene phase")
                    }
                }
        }
    }
}
