import SwiftUI

struct Product: Identifiable {
    let id: Int
    let name: String
}

enum ProductLoadState {
    case idle
    case loading
    case success([Product])
    case empty
    case failure(String)
    case cancelled
}

enum ProductServiceError: Error {
    case serverUnavailable
}

struct ProductService {

    func fetchProducts(mode: String) async throws -> [Product] {
        try await Task.sleep(nanoseconds: 2_000_000_000)
        try Task.checkCancellation()

        if mode == "failure" {
            throw ProductServiceError.serverUnavailable
        }

        if mode == "empty" {
            return []
        }

        return [
            Product(id: 1, name: "MacBook"),
            Product(id: 2, name: "iPhone"),
            Product(id: 3, name: "iPad")
        ]
    }
}

@MainActor
final class ProductViewModel: ObservableObject {
    @Published private(set) var state: ProductLoadState = .idle

    private let service = ProductService()
    private var loadingTask: Task<Void, Never>?

    func load(mode: String = "success") {
        loadingTask?.cancel()

        loadingTask = Task {
            state = .loading

            do {
                let products = try await service.fetchProducts(mode: mode)
                try Task.checkCancellation()

                if products.isEmpty {
                    state = .empty
                } else {
                    state = .success(products)
                }
            } catch is CancellationError {
                state = .cancelled
            } catch {
                state = .failure("Unable to fetch products. Please try again.")
            }
        }
    }

    func cancel() {
        loadingTask?.cancel()
        loadingTask = nil
        state = .cancelled
    }
}

struct AsyncProductsView: View {
    @StateObject private var viewModel = ProductViewModel()

    var body: some View {
        VStack(spacing: 18) {
            Text("Async Product Loader")
                .font(.largeTitle)
                .bold()

            Group {
                switch viewModel.state {
                case .idle:
                    Text("Press a button to fetch products.")

                case .loading:
                    ProgressView("Loading products...")

                case .success(let products):
                    List(products) { product in
                        Text(product.name)
                    }
                    .frame(height: 180)

                case .empty:
                    Text("No products found.")

                case .failure(let message):
                    Text(message)
                        .foregroundStyle(.red)

                case .cancelled:
                    Text("Operation cancelled.")
                }
            }

            Button("Load Products") {
                viewModel.load(mode: "success")
            }
            .buttonStyle(.borderedProminent)

            Button("Load Empty Result") {
                viewModel.load(mode: "empty")
            }
            .buttonStyle(.bordered)

            Button("Simulate Failure") {
                viewModel.load(mode: "failure")
            }
            .buttonStyle(.bordered)

            Button("Cancel") {
                viewModel.cancel()
            }
            .buttonStyle(.bordered)
        }
        .padding()
    }
}

#Preview {
    AsyncProductsView()
}
