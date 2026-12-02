import UIKit

@MainActor
final class ControlsViewController: UIViewController {

    private let nameField = UITextField()
    private let notificationSwitch = UISwitch()
    private let levelControl = UISegmentedControl(
        items: ["Beginner", "Intermediate", "Advanced"]
    )
    private let progressSlider = UISlider()
    private let datePicker = UIDatePicker()
    private let summaryLabel = UILabel()

    override func viewDidLoad() {
        super.viewDidLoad()

        logLifecycle("viewDidLoad")
        title = "UI Controls Demo"
        view.backgroundColor = .systemBackground

        setupUI()
        updateSummary()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        logLifecycle("viewWillAppear")
        updateSummary()
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        logLifecycle("viewDidAppear")
    }

    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        logLifecycle("viewWillDisappear")
    }

    override func viewDidDisappear(_ animated: Bool) {
        super.viewDidDisappear(animated)
        logLifecycle("viewDidDisappear")
    }

    private func logLifecycle(_ method: String) {
        print("Lifecycle: \(method)")
    }

    private func setupUI() {
        nameField.placeholder = "Enter your name"
        nameField.borderStyle = .roundedRect
        nameField.accessibilityLabel = "Student name"
        nameField.addTarget(
            self,
            action: #selector(controlChanged),
            for: .editingChanged
        )

        notificationSwitch.isOn = true
        notificationSwitch.accessibilityLabel = "Notifications enabled"
        notificationSwitch.addTarget(
            self,
            action: #selector(controlChanged),
            for: .valueChanged
        )

        levelControl.selectedSegmentIndex = 0
        levelControl.accessibilityLabel = "Course level"
        levelControl.addTarget(
            self,
            action: #selector(controlChanged),
            for: .valueChanged
        )

        progressSlider.minimumValue = 0
        progressSlider.maximumValue = 100
        progressSlider.value = 50
        progressSlider.accessibilityLabel = "Course progress"
        progressSlider.addTarget(
            self,
            action: #selector(controlChanged),
            for: .valueChanged
        )

        datePicker.datePickerMode = .date
        datePicker.preferredDatePickerStyle = .compact
        datePicker.accessibilityLabel = "Course completion date"
        datePicker.addTarget(
            self,
            action: #selector(controlChanged),
            for: .valueChanged
        )

        summaryLabel.numberOfLines = 0
        summaryLabel.font = .systemFont(ofSize: 16)
        summaryLabel.textAlignment = .left
        summaryLabel.backgroundColor = .secondarySystemBackground
        summaryLabel.layer.cornerRadius = 10
        summaryLabel.clipsToBounds = true

        let nameTitle = makeLabel("Student Name")
        let notificationTitle = makeLabel("Notifications")
        let levelTitle = makeLabel("Course Level")
        let progressTitle = makeLabel("Progress")
        let dateTitle = makeLabel("Completion Date")
        let summaryTitle = makeLabel("Live Summary")

        let notificationRow = UIStackView(arrangedSubviews: [
            notificationTitle,
            notificationSwitch
        ])
        notificationRow.axis = .horizontal
        notificationRow.distribution = .equalSpacing

        let stack = UIStackView(arrangedSubviews: [
            nameTitle,
            nameField,
            notificationRow,
            levelTitle,
            levelControl,
            progressTitle,
            progressSlider,
            dateTitle,
            datePicker,
            summaryTitle,
            summaryLabel
        ])

        stack.axis = .vertical
        stack.spacing = 12
        stack.translatesAutoresizingMaskIntoConstraints = false

        let scrollView = UIScrollView()
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(scrollView)
        scrollView.addSubview(stack)

        NSLayoutConstraint.activate([
            scrollView.leadingAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.leadingAnchor
            ),
            scrollView.trailingAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.trailingAnchor
            ),
            scrollView.topAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.topAnchor
            ),
            scrollView.bottomAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.bottomAnchor
            ),

            stack.leadingAnchor.constraint(
                equalTo: scrollView.contentLayoutGuide.leadingAnchor,
                constant: 20
            ),
            stack.trailingAnchor.constraint(
                equalTo: scrollView.contentLayoutGuide.trailingAnchor,
                constant: -20
            ),
            stack.topAnchor.constraint(
                equalTo: scrollView.contentLayoutGuide.topAnchor,
                constant: 20
            ),
            stack.bottomAnchor.constraint(
                equalTo: scrollView.contentLayoutGuide.bottomAnchor,
                constant: -20
            ),
            stack.widthAnchor.constraint(
                equalTo: scrollView.frameLayoutGuide.widthAnchor,
                constant: -40
            ),

            nameField.heightAnchor.constraint(equalToConstant: 44),
            summaryLabel.heightAnchor.constraint(greaterThanOrEqualToConstant: 110)
        ])

        let tap = UITapGestureRecognizer(
            target: self,
            action: #selector(dismissKeyboard)
        )
        tap.cancelsTouchesInView = false
        view.addGestureRecognizer(tap)
    }

    private func makeLabel(_ text: String) -> UILabel {
        let label = UILabel()
        label.text = text
        label.font = .boldSystemFont(ofSize: 16)
        return label
    }

    @objc private func controlChanged() {
        updateSummary()
    }

    private func updateSummary() {
        let name = nameField.text?.isEmpty == false
            ? nameField.text!
            : "Not entered"

        let levels = ["Beginner", "Intermediate", "Advanced"]
        let selectedLevel = levels[max(0, levelControl.selectedSegmentIndex)]

        let notifications = notificationSwitch.isOn ? "Enabled" : "Disabled"
        let progress = Int(progressSlider.value)
        let formatter = DateFormatter()
        formatter.dateStyle = .medium

        summaryLabel.text = """
        Student: \(name)
        Notifications: \(notifications)
        Course Level: \(selectedLevel)
        Progress: \(progress)%
        Completion Date: \(formatter.string(from: datePicker.date))
        """
    }

    @objc private func dismissKeyboard() {
        view.endEditing(true)
    }
}
