import UIKit

struct TaskItem: Sendable {
    let id: Int
    let title: String
}

struct UserProfile: Sendable {
    let name: String
}

enum TaskListState {
    case loading
    case success([TaskItem], UserProfile)
    case error(String)
    case cancelled
}

enum AssessmentError: Error {
    case taskServiceFailed
}

@MainActor
final class TaskListViewModel {

    var onStateChange: ((TaskListState) -> Void)?

    private var fetchTask: Task<Void, Never>?

    func loadData() {
        fetchTask?.cancel()
        onStateChange?(.loading)

        fetchTask = Task {
            do {
                async let tasks = Self.fetchTasks()
                async let profile = Self.fetchProfile()

                let (taskItems, user) = try await (tasks, profile)
                try Task.checkCancellation()

                onStateChange?(.success(taskItems, user))
            } catch is CancellationError {
                onStateChange?(.cancelled)
            } catch {
                onStateChange?(.error("Unable to load dashboard data."))
            }

            fetchTask = nil
        }
    }

    func cancelLoading() {
        fetchTask?.cancel()
    }

    nonisolated private static func fetchTasks() async throws -> [TaskItem] {
        try await Task.sleep(nanoseconds: 2_000_000_000)
        try Task.checkCancellation()

        return [
            TaskItem(id: 1, title: "Complete Swift basics"),
            TaskItem(id: 2, title: "Practice UIKit"),
            TaskItem(id: 3, title: "Study concurrency")
        ]
    }

    nonisolated private static func fetchProfile() async throws -> UserProfile {
        try await Task.sleep(nanoseconds: 1_500_000_000)
        try Task.checkCancellation()

        return UserProfile(name: "Training Student")
    }
}

@MainActor
final class AssessmentM2ViewController: UIViewController {

    private let viewModel = TaskListViewModel()
    private let statusLabel = UILabel()
    private let loadButton = UIButton(type: .system)
    private let cancelButton = UIButton(type: .system)
    private let errorButton = UIButton(type: .system)
    private let activityIndicator = UIActivityIndicatorView(style: .large)

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "MVVM Concurrency"
        view.backgroundColor = .systemBackground
        setupUI()
        bindViewModel()
    }

    private func setupUI() {
        statusLabel.text = "Tap Load Dashboard"
        statusLabel.numberOfLines = 0
        statusLabel.textAlignment = .center

        loadButton.setTitle("Load Dashboard", for: .normal)
        loadButton.addTarget(
            self,
            action: #selector(loadDashboard),
            for: .touchUpInside
        )

        cancelButton.setTitle("Cancel", for: .normal)
        errorButton.setTitle("Simulate Error", for: .normal)
        errorButton.addTarget(self, action: #selector(showError), for: .touchUpInside)
        cancelButton.addTarget(
            self,
            action: #selector(cancelDashboard),
            for: .touchUpInside
        )

        let stack = UIStackView(arrangedSubviews: [
            statusLabel,
            activityIndicator,
            loadButton,
            cancelButton
        ])
        stack.axis = .vertical
        stack.spacing = 22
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

    private func bindViewModel() {
        viewModel.onStateChange = { [weak self] state in
            guard let self else { return }

            switch state {
            case .loading:
                self.statusLabel.text = "Loading tasks and profile..."
                self.activityIndicator.startAnimating()
                self.loadButton.isEnabled = false
                self.cancelButton.isEnabled = true

            case .success(let tasks, let profile):
                let taskText = tasks
                    .map { "\($0.id). \($0.title)" }
                    .joined(separator: "\n")

                self.statusLabel.text = """
                Welcome, \(profile.name)

                Tasks:
                \(taskText)
                """
                self.activityIndicator.stopAnimating()
                self.loadButton.isEnabled = true
                self.cancelButton.isEnabled = false

            case .error(let message):
                self.statusLabel.text = "Error: \(message)"
                self.activityIndicator.stopAnimating()
                self.loadButton.isEnabled = true
                self.cancelButton.isEnabled = false

            case .cancelled:
                self.statusLabel.text = "Loading cancelled."
                self.activityIndicator.stopAnimating()
                self.loadButton.isEnabled = true
                self.cancelButton.isEnabled = false
            }
        }
    }

    @objc private func loadDashboard() {
        viewModel.loadData()
    }

    @objc private func showError() {
        viewModel.onStateChange?(.error("Simulated service failure."))
    }

    @objc private func cancelDashboard() {
        viewModel.cancelLoading()
    }
}

