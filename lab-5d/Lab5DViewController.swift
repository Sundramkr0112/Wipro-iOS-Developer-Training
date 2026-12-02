import UIKit

actor SafeCounter {
    private var value = 0

    func increment() {
        value += 1
    }

    func getValue() -> Int {
        value
    }

    func reset() {
        value = 0
    }
}

@MainActor
final class Lab5DViewController: UIViewController {

    private let counter = SafeCounter()
    private let resultLabel = UILabel()
    private let runButton = UIButton(type: .system)
    private let resetButton = UIButton(type: .system)

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Concurrency Safety"
        view.backgroundColor = .systemBackground
        setupUI()
    }

    private func setupUI() {
        resultLabel.text = "Counter: 0"
        resultLabel.textAlignment = .center
        resultLabel.numberOfLines = 0

        runButton.setTitle("Run 1000 Concurrent Updates", for: .normal)
        runButton.addTarget(
            self,
            action: #selector(runConcurrentUpdates),
            for: .touchUpInside
        )

        resetButton.setTitle("Reset Counter", for: .normal)
        resetButton.addTarget(
            self,
            action: #selector(resetCounter),
            for: .touchUpInside
        )

        let stack = UIStackView(arrangedSubviews: [
            resultLabel,
            runButton,
            resetButton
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

    @objc private func runConcurrentUpdates() {
        runButton.isEnabled = false
        resultLabel.text = "Running concurrent updates..."

        Task {
            await withTaskGroup(of: Void.self) { group in
                for _ in 0..<1000 {
                    group.addTask {
                        await sharedCounter.increment()
                    }
                }
            }

            let finalValue = await counter.getValue()
            resultLabel.text = "Safe counter value: \(finalValue)"
            runButton.isEnabled = true
        }
    }

    @objc private func resetCounter() {
        Task {
            await counter.reset()
            let value = await counter.getValue()
            resultLabel.text = "Counter: \(value)"
        }
    }
}

