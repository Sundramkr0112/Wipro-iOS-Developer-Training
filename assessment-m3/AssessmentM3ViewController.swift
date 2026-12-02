import UIKit

final class AssessmentM3ViewController: UIViewController, UITextFieldDelegate {

    private let nameField = UITextField()
    private let emailField = UITextField()
    private let statusLabel = UILabel()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Student Profile"
        view.backgroundColor = .systemBackground
        setupForm()
    }

    private func setupForm() {
        let stack = UIStackView()
        stack.axis = .vertical
        stack.spacing = 16
        stack.translatesAutoresizingMaskIntoConstraints = false

        let heading = UILabel()
        heading.text = "Create Your Profile"
        heading.font = .boldSystemFont(ofSize: 25)

        configureField(nameField, placeholder: "Enter your name")
        configureField(emailField, placeholder: "Enter your email")
        emailField.keyboardType = .emailAddress
        emailField.autocapitalizationType = .none

        let submitButton = UIButton(type: .system)
        submitButton.setTitle("Submit and Open Directory", for: .normal)
        submitButton.titleLabel?.font = .boldSystemFont(ofSize: 17)
        submitButton.addTarget(self, action: #selector(submitForm), for: .touchUpInside)

        statusLabel.textColor = .systemRed
        statusLabel.numberOfLines = 0

        stack.addArrangedSubview(heading)
        stack.addArrangedSubview(nameField)
        stack.addArrangedSubview(emailField)
        stack.addArrangedSubview(submitButton)
        stack.addArrangedSubview(statusLabel)

        view.addSubview(stack)

        NSLayoutConstraint.activate([
            stack.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 24),
            stack.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -24),
            stack.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 40)
        ])
    }

    private func configureField(_ field: UITextField, placeholder: String) {
        field.placeholder = placeholder
        field.borderStyle = .roundedRect
        field.autocorrectionType = .no
        field.delegate = self
        field.heightAnchor.constraint(equalToConstant: 48).isActive = true
    }

    @objc private func submitForm() {
        view.endEditing(true)

        let name = nameField.text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        let email = emailField.text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""

        guard !name.isEmpty else {
            statusLabel.text = "Please enter your name."
            return
        }

        guard isValidEmail(email) else {
            statusLabel.text = "Please enter a valid email address."
            return
        }

        statusLabel.textColor = .systemGreen
        statusLabel.text = "Profile submitted successfully."

        let directory = NetworkDirectoryViewController()
        navigationController?.pushViewController(directory, animated: true)
    }

    private func isValidEmail(_ email: String) -> Bool {
        let parts = email.split(separator: "@")
        guard parts.count == 2 else { return false }
        return parts[1].contains(".") && !email.contains(" ")
    }

    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        if textField == nameField {
            emailField.becomeFirstResponder()
        } else {
            textField.resignFirstResponder()
        }
        return true
    }
}
