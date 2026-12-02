import UIKit

@MainActor
final class ProfileFormViewController: UIViewController {

    private let nameField = UITextField()
    private let emailField = UITextField()
    private let courseField = UITextField()
    private let submitButton = UIButton(type: .system)
    private let errorLabel = UILabel()

    override func viewDidLoad() {
        super.viewDidLoad()

        title = "Student Profile"
        view.backgroundColor = .systemBackground

        setupForm()
        setupKeyboardHandling()
    }

    private func setupForm() {
        configureField(
            nameField,
            placeholder: "Enter your name",
            accessibility: "Name"
        )

        configureField(
            emailField,
            placeholder: "Enter your email",
            accessibility: "Email"
        )
        emailField.keyboardType = .emailAddress
        emailField.textContentType = .emailAddress
        emailField.autocapitalizationType = .none

        configureField(
            courseField,
            placeholder: "Enter your course",
            accessibility: "Course"
        )
        courseField.textContentType = .none

        submitButton.setTitle("Submit Profile", for: .normal)
        submitButton.titleLabel?.font = .boldSystemFont(ofSize: 18)
        submitButton.addTarget(
            self,
            action: #selector(submitProfile),
            for: .touchUpInside
        )

        errorLabel.textColor = .systemRed
        errorLabel.numberOfLines = 0
        errorLabel.textAlignment = .center
        errorLabel.accessibilityLiveRegion = .assertive

        let stack = UIStackView(arrangedSubviews: [
            nameField,
            emailField,
            courseField,
            errorLabel,
            submitButton
        ])

        stack.axis = .vertical
        stack.spacing = 18
        stack.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(stack)

        NSLayoutConstraint.activate([
            nameField.heightAnchor.constraint(equalToConstant: 50),
            emailField.heightAnchor.constraint(equalToConstant: 50),
            courseField.heightAnchor.constraint(equalToConstant: 50),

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
                constant: 40
            )
        ])
    }

    private func configureField(
        _ field: UITextField,
        placeholder: String,
        accessibility: String
    ) {
        field.placeholder = placeholder
        field.borderStyle = .roundedRect
        field.autocorrectionType = .no
        field.accessibilityLabel = accessibility
        field.returnKeyType = .next
        field.delegate = self
    }

    @objc private func submitProfile() {
        view.endEditing(true)

        let name = nameField.text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        let email = emailField.text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        let course = courseField.text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""

        guard !name.isEmpty, !email.isEmpty, !course.isEmpty else {
            errorLabel.text = "Please fill in all required fields."
            return
        }

        guard email.contains("@"),
              let emailDomain = email.split(separator: "@").last,
              emailDomain.contains(".") else {
            errorLabel.text = "Please enter a valid email address."
            return
        }

        errorLabel.text = ""

        let alert = UIAlertController(
            title: "Profile Submitted",
            message: "Welcome, \(name)! Your \(course) profile was submitted.",
            preferredStyle: .alert
        )

        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }

    private func setupKeyboardHandling() {
        let tap = UITapGestureRecognizer(
            target: self,
            action: #selector(dismissKeyboard)
        )
        tap.cancelsTouchesInView = false
        view.addGestureRecognizer(tap)
    }

    @objc private func dismissKeyboard() {
        view.endEditing(true)
    }
}

extension ProfileFormViewController: UITextFieldDelegate {

    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        switch textField {
        case nameField:
            emailField.becomeFirstResponder()
        case emailField:
            courseField.becomeFirstResponder()
        default:
            textField.resignFirstResponder()
        }

        return true
    }
}
