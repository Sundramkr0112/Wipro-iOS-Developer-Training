import UIKit

class GCDViewController: UIViewController {

    private let titleLabel = UILabel()
    private let statusLabel = UILabel()
    private let activityIndicator = UIActivityIndicatorView(style: .large)
    private let startButton = UIButton(type: .system)

    override func viewDidLoad() {
        super.viewDidLoad()

        view.backgroundColor = .systemBackground
        setupUI()
        logQueue("viewDidLoad")
    }

    private func setupUI() {
        titleLabel.text = "GCD Background Task"
        titleLabel.font = .boldSystemFont(ofSize: 25)
        titleLabel.textAlignment = .center

        statusLabel.text = "Press Start to begin"
        statusLabel.textAlignment = .center
        statusLabel.numberOfLines = 0

        startButton.setTitle("Start Operation", for: .normal)
        startButton.titleLabel?.font = .boldSystemFont(ofSize: 18)
        startButton.addTarget(
            self,
            action: #selector(startOperation),
            for: .touchUpInside
        )

        let stack = UIStackView(arrangedSubviews: [
            titleLabel,
            statusLabel,
            activityIndicator,
            startButton
        ])

        stack.axis = .vertical
        stack.spacing = 24
        stack.alignment = .fill
        stack.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(stack)

        NSLayoutConstraint.activate([
            stack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 25),
            stack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -25),
            stack.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
    }

    @objc private func startOperation() {
        startButton.isEnabled = false
        statusLabel.text = "Loading..."
        activityIndicator.startAnimating()

        logQueue("Operation started")

        DispatchQueue.global(qos: .userInitiated).async {
            print("[Background] Slow operation started")
            print("[Background] Main thread: \(Thread.isMainThread)")

            Thread.sleep(forTimeInterval: 3)

            let result = "Background operation completed successfully"

            DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                print("[Main] Updating interface")
                print("[Main] Main thread: \(Thread.isMainThread)")

                self.statusLabel.text = result
                self.activityIndicator.stopAnimating()
                self.startButton.isEnabled = true
            }
        }
    }

    private func logQueue(_ message: String) {
        print("[\(message)] Main thread: \(Thread.isMainThread)")
    }
}
