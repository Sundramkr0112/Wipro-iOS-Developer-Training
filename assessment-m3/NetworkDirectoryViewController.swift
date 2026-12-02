import UIKit

final class NetworkDirectoryViewController: UITableViewController {

    private let service = DirectoryService()
    private var users: [DirectoryUser] = []
    private var isLoading = false
    private var errorMessage: String?

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "User Directory"
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "UserCell")
        tableView.rowHeight = 72
        fetchUsers()
    }

    private func fetchUsers() {
        isLoading = true
        errorMessage = nil
        tableView.reloadData()

        service.fetchUsers { [weak self] result in
            DispatchQueue.main.async {
                guard let self else { return }
                self.isLoading = false

                switch result {
                case .success(let fetchedUsers):
                    self.users = fetchedUsers
                    self.errorMessage = fetchedUsers.isEmpty ? "No users found." : nil
                case .failure:
                    self.users = []
                    self.errorMessage = "Unable to load users. Check your connection and try again."
                }

                self.tableView.reloadData()
            }
        }
    }

    override func numberOfSections(in tableView: UITableView) -> Int {
        1
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if isLoading || errorMessage != nil {
            return 1
        }
        return users.count
    }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "UserCell", for: indexPath)

        if isLoading {
            cell.textLabel?.text = "Loading users..."
            cell.textLabel?.textColor = .secondaryLabel
            cell.accessoryType = .none
            return cell
        }

        if let errorMessage {
            cell.textLabel?.text = errorMessage + " Tap to retry."
            cell.textLabel?.textColor = .systemRed
            cell.textLabel?.numberOfLines = 0
            cell.accessoryType = .none
            return cell
        }

        let user = users[indexPath.row]
        var content = cell.defaultContentConfiguration()
        content.text = user.name
        content.secondaryText = user.email
        cell.contentConfiguration = content
        cell.accessoryType = .disclosureIndicator
        return cell
    }

    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)

        if errorMessage != nil {
            fetchUsers()
            return
        }

        guard !isLoading, users.indices.contains(indexPath.row) else { return }

        let detail = UserDetailViewController(user: users[indexPath.row])
        navigationController?.pushViewController(detail, animated: true)
    }
}
