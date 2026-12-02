import UIKit

final class UserDetailViewController: UIViewController {

    private let user: DirectoryUser

    init(user: DirectoryUser) {
        self.user = user
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        return nil
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "User Details"
        view.backgroundColor = .systemBackground
        setupDetails()
    }

    private func setupDetails() {
        let details = [
            "Name: \(user.name)",
            "Username: \(user.username)",
            "Email: \(user.email)",
            "Phone: \(user.phone)",
            "Website: \(user.website)",
            "Company: \(user.company.name)"
        ]

        let label = UILabel()
        label.text = details.joined(separator: "\n\n")
        label.numberOfLines = 0
        label.font = .systemFont(ofSize: 17)
        label.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(label)

        NSLayoutConstraint.activate([
            label.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 24),
            label.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 24),
            label.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -24)
        ])
    }
}
