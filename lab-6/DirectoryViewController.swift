import UIKit

struct DirectoryUser: Codable, Identifiable, Sendable {
    let id: Int
    let name: String
    let email: String
    let website: String
}

enum DirectoryError: LocalizedError {
    case invalidURL
    case invalidResponse
    case serverError(Int)
    case decodingFailed
    case networkFailed(String)

    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "The API URL is invalid."
        case .invalidResponse:
            return "The server returned an invalid response."
        case .serverError(let code):
            return "Server error. HTTP status: \(code)"
        case .decodingFailed:
            return "Could not decode the server response."
        case .networkFailed(let message):
            return "Network error: \(message)"
        }
    }
}

struct UserService: Sendable {

    private let endpoint: String

    init(endpoint: String = "https://jsonplaceholder.typicode.com/users") {
        self.endpoint = endpoint
    }

    func fetchUsers() async throws -> [DirectoryUser] {
        guard
            let components = URLComponents(string: endpoint),
            let scheme = components.scheme,
            scheme == "https" || scheme == "http",
            components.host != nil,
            let url = components.url
        else {
            throw DirectoryError.invalidURL
        }

        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.timeoutInterval = 20

        let data: Data
        let response: URLResponse

        do {
            (data, response) = try await URLSession.shared.data(for: request)
        } catch {
            throw DirectoryError.networkFailed(error.localizedDescription)
        }

        guard let httpResponse = response as? HTTPURLResponse else {
            throw DirectoryError.invalidResponse
        }

        guard (200...299).contains(httpResponse.statusCode) else {
            throw DirectoryError.serverError(httpResponse.statusCode)
        }

        do {
            return try JSONDecoder().decode([DirectoryUser].self, from: data)
        } catch {
            throw DirectoryError.decodingFailed
        }
    }
}

@MainActor
final class DirectoryViewController: UITableViewController {

    private let service = UserService()
    private var users: [DirectoryUser] = []
    private var loadingTask: Task<Void, Never>?

    private let statusLabel: UILabel = {
        let label = UILabel()
        label.textAlignment = .center
        label.numberOfLines = 0
        label.textColor = .secondaryLabel
        label.text = "Loading users..."
        return label
    }()

    override func viewDidLoad() {
        super.viewDidLoad()

        title = "User Directory"
        tableView.register(
            UITableViewCell.self,
            forCellReuseIdentifier: "UserCell"
        )

        tableView.rowHeight = 65

        navigationItem.rightBarButtonItem = UIBarButtonItem(
            title: "Retry",
            style: .plain,
            target: self,
            action: #selector(retryLoading)
        )

        tableView.backgroundView = statusLabel
        loadUsers()
    }

    private func loadUsers() {
        loadingTask?.cancel()

        tableView.backgroundView = statusLabel
        statusLabel.text = "Loading users..."
        navigationItem.rightBarButtonItem?.isEnabled = false

        loadingTask = Task { [weak self] in
            guard let self else { return }

            do {
                let fetchedUsers = try await service.fetchUsers()
                try Task.checkCancellation()

                users = fetchedUsers

                if users.isEmpty {
                    statusLabel.text = "No users found."
                    tableView.backgroundView = statusLabel
                } else {
                    tableView.backgroundView = nil
                }

                tableView.reloadData()
            } catch is CancellationError {
                statusLabel.text = "Request cancelled. Tap Retry."
                tableView.backgroundView = statusLabel
            } catch {
                statusLabel.text = error.localizedDescription
                tableView.backgroundView = statusLabel
            }

            navigationItem.rightBarButtonItem?.isEnabled = true
            loadingTask = nil
        }
    }

    @objc private func retryLoading() {
        loadUsers()
    }

    override func tableView(
        _ tableView: UITableView,
        numberOfRowsInSection section: Int
    ) -> Int {
        users.count
    }

    override func tableView(
        _ tableView: UITableView,
        cellForRowAt indexPath: IndexPath
    ) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(
            withIdentifier: "UserCell",
            for: indexPath
        )

        let user = users[indexPath.row]

        var content = cell.defaultContentConfiguration()
        content.text = user.name
        content.secondaryText = user.email
        cell.contentConfiguration = content
        cell.accessoryType = .disclosureIndicator

        return cell
    }

    override func tableView(
        _ tableView: UITableView,
        didSelectRowAt indexPath: IndexPath
    ) {
        tableView.deselectRow(at: indexPath, animated: true)

        let selectedUser = users[indexPath.row]
        let detailController = UserDetailViewController(user: selectedUser)

        navigationController?.pushViewController(
            detailController,
            animated: true
        )
    }
}

@MainActor
final class UserDetailViewController: UIViewController {

    private let user: DirectoryUser

    init(user: DirectoryUser) {
        self.user = user
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("Use init(user:) to create this screen.")
    }

    override func viewDidLoad() {
        super.viewDidLoad()

        title = "User Details"
        view.backgroundColor = .systemBackground

        let nameLabel = makeLabel("Name: \(user.name)")
        let emailLabel = makeLabel("Email: \(user.email)")
        let websiteLabel = makeLabel("Website: \(user.website)")

        let stack = UIStackView(arrangedSubviews: [
            nameLabel,
            emailLabel,
            websiteLabel
        ])

        stack.axis = .vertical
        stack.spacing = 20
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
            stack.topAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.topAnchor,
                constant: 30
            )
        ])
    }

    private func makeLabel(_ text: String) -> UILabel {
        let label = UILabel()
        label.text = text
        label.numberOfLines = 0
        label.font = .systemFont(ofSize: 17)
        return label
    }
}
