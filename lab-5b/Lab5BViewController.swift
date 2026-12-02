import UIKit

struct Product: Sendable {
    let id: Int
    let name: String
}

enum FetchMode: Int {
    case success = 0
    case empty = 1
    case failure = 2
}

enum ProductError: Error {
    case serverFailure
}

@MainActor
final class Lab5BViewController: UIViewController {

    private let statusLabel = UILabel()
    private let modeControl = UISegmentedControl(items: [
        "Success", "Empty", "Failure"
    ])
    private let loadButton = UIButton(type: .system)
    private let cancelButton = UIButton(type: .system)

    private var loadTask: Task<Void, Never>?

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Async Await Demo"
        view.backgroundColor = .systemBackground
        setupUI()
    }

    private func setupUI() {
        statusLabel.text = "Choose a result and tap Load"
        statusLabel.textAlignment = .center
        statusLabel.numberOfLines = 0

        modeControl.selectedSegmentIndex = FetchMode.success.rawValue

        loadButton.setTitle("Load Products", for: .normal)
        loadButton.addTarget(
            self,
            action: #selector(loadProducts),
            for: .touchUpInside
        )

        cancelButton.setTitle("Cancel", for: .normal)
        cancelButton.isEnabled = false
        cancelButton.addTarget(
            self,
            action: #selector(cancelLoading),
            for: .touchUpInside
        )

        let stack = UIStackView(arrangedSubviews: [
            modeControl,
            statusLabel,
            loadButton,
            cancelButton
        ])
        stack.axis = .vertical
        stack.spacing = 24
        stack.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(stack)

        NSLayoutConstraint.activate([
            stack.leadingAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.leadingAnchor,
                constant: 24
            ),
            stack.trailingAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.trailingAnchor,
                constant: -24
            ),
            stack.centerYAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.centerYAnchor
            )
        ])
    }

    @objc private func loadProducts() {
        loadTask?.cancel()

        let selectedMode = FetchMode(
            rawValue: modeControl.selectedSegmentIndex
        ) ?? .success

        statusLabel.text = "Loading products..."
        loadButton.isEnabled = false
        cancelButton.isEnabled = true

        loadTask = Task {
            do {
                let products = try await fetchProducts(mode: selectedMode)
                try Task.checkCancellation()

                if products.isEmpty {
                    statusLabel.text = "Empty: No products found."
                } else {
                    let names = products.map(\.name).joined(separator: "\n")
                    statusLabel.text = "Success:\n\(names)"
                }
            } catch is CancellationError {
                statusLabel.text = "Cancelled by user."
            } catch {
                statusLabel.text = "Failure: Unable to fetch products."
            }

            loadButton.isEnabled = true
            cancelButton.isEnabled = false
            loadTask = nil
        }
    }

    @objc private func cancelLoading() {
        loadTask?.cancel()
    }

    private func fetchProducts(mode: FetchMode) async throws -> [Product] {
        try await Task.sleep(nanoseconds: 3_000_000_000)

        try Task.checkCancellation()

        switch mode {
        case .success:
            return [
                Product(id: 1, name: "Swift Programming"),
                Product(id: 2, name: "iOS Development"),
                Product(id: 3, name: "Mobile App Design")
            ]

        case .empty:
            return []

        case .failure:
            throw ProductError.serverFailure
        }
    }
}
