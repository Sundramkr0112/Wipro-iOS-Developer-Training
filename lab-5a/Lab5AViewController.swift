import UIKit

private func logEvent(_ message: String) {
    let queue = Thread.isMainThread ? "MAIN THREAD" : "BACKGROUND THREAD"
    print("[\(queue)] \(message)")
}

@MainActor
final class Lab5AViewController: UIViewController {

    private let statusLabel = UILabel()
    private let activityIndicator = UIActivityIndicatorView(style: .large)
    private let submitButton = UIButton(type: .system)

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        title = "GCD Queue Demo"
        setupUI()
        logEvent("viewDidLoad: UI created")
    }

    private func setupUI() {
        statusLabel.text = "Press Start to load data"
        statusLabel.textAlignment = .center
        statusLabel.numberOfLines = 0

        activityIndicator.hidesWhenStopped = true

        submitButton.setTitle("Start Operation", for: .normal)
        submitButton.addTarget(
            self,
            action: #selector(startOperation),
            for: .touchUpInside
        )

        let stack = UIStackView(arrangedSubviews: [
            statusLabel,
            activityIndicator,
            submitButton
        ])
        stack.axis = .vertical
        stack.spacing = 24
        stack.alignment = .fill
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

    @objc private func startOperation() {
        guard !activityIndicator.isAnimating else { return }

        submitButton.isEnabled = false
        activityIndicator.startAnimating()
        statusLabel.text = "Loading..."

        logEvent("Button tapped; operation started")

        DispatchQueue.global(qos: .userInitiated).asyncAfter(
            deadline: .now() + 3
        ) {
            logEvent("Background operation completed")

            let result = "Data loaded successfully"

            DispatchQueue.main.async {
                Task { @MainActor in
                    self.statusLabel.text = result
                    self.activityIndicator.stopAnimating()
                    self.submitButton.isEnabled = true
                    logEvent("UI updated on the main queue")
                }
            }
        }
    }
}
