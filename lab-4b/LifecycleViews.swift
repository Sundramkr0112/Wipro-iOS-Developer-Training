import SwiftUI

final class LifecycleViewModel: ObservableObject {
    @Published var refreshCount = 0

    @AppStorage("lifecycleDraft") var draft = ""

    func refreshIfNeeded() {
        refreshCount += 1
        print("[Refresh] Lightweight refresh number: \(refreshCount)")
    }

    func saveDraft() {
        print("[Storage] Draft saved when scene enters background")
    }
}

struct LifecycleHomeView: View {
    @EnvironmentObject private var model: LifecycleViewModel
    @State private var note = ""

    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                Text("Lifecycle Demonstration")
                    .font(.title)
                    .bold()

                TextField("Write a draft", text: $note)
                    .textFieldStyle(.roundedBorder)

                NavigationLink("Open Second Screen") {
                    LifecycleDetailView()
                }
                .buttonStyle(.borderedProminent)

                Text("Refresh count: \(model.refreshCount)")
            }
            .padding()
            .navigationTitle("Home")
            .onAppear {
                print("[Home] onAppear")
                note = model.draft
            }
            .onDisappear {
                print("[Home] onDisappear")
                model.draft = note
            }
        }
    }
}

struct LifecycleDetailView: View {
    @EnvironmentObject private var model: LifecycleViewModel

    var body: some View {
        VStack(spacing: 20) {
            Text("Second Screen")
                .font(.largeTitle)
                .bold()

            Text("Refresh count: \(model.refreshCount)")

            Text("Go back to the home screen.")
        }
        .padding()
        .navigationTitle("Details")
        .onAppear {
            print("[Details] onAppear")
        }
        .onDisappear {
            print("[Details] onDisappear")
        }
    }
}
