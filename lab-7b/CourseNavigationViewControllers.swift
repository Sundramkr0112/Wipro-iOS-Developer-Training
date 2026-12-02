import UIKit

struct Course: Identifiable {
    let id: Int
    let title: String
    let instructor: String
    let description: String
}

@MainActor
final class CourseListViewController: UITableViewController {

    private let courses = [
        Course(
            id: 1,
            title: "Swift Basics",
            instructor: "Apple Learning",
            description: "Learn variables, functions, structures, and Swift fundamentals."
        ),
        Course(
            id: 2,
            title: "UIKit Development",
            instructor: "iOS Training Team",
            description: "Build user interfaces using UIKit, views, controls, and Auto Layout."
        ),
        Course(
            id: 3,
            title: "Swift Concurrency",
            instructor: "iOS Training Team",
            description: "Learn async/await, tasks, actors, and structured concurrency."
        ),
        Course(
            id: 4,
            title: "Networking",
            instructor: "iOS Training Team",
            description: "Fetch and decode JSON data using URLSession and Codable."
        )
    ]

    override func viewDidLoad() {
        super.viewDidLoad()

        title = "Course Directory"
        tableView.register(
            UITableViewCell.self,
            forCellReuseIdentifier: "CourseCell"
        )
        tableView.rowHeight = 65
    }

    override func tableView(
        _ tableView: UITableView,
        numberOfRowsInSection section: Int
    ) -> Int {
        courses.count
    }

    override func tableView(
        _ tableView: UITableView,
        cellForRowAt indexPath: IndexPath
    ) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(
            withIdentifier: "CourseCell",
            for: indexPath
        )

        let course = courses[indexPath.row]

        var content = cell.defaultContentConfiguration()
        content.text = course.title
        content.secondaryText = course.instructor
        cell.contentConfiguration = content
        cell.accessoryType = .disclosureIndicator

        return cell
    }

    override func tableView(
        _ tableView: UITableView,
        didSelectRowAt indexPath: IndexPath
    ) {
        tableView.deselectRow(at: indexPath, animated: true)

        let selectedCourse = courses[indexPath.row]
        let detail = CourseDetailViewController(course: selectedCourse)

        navigationController?.pushViewController(
            detail,
            animated: true
        )
    }
}

@MainActor
final class CourseDetailViewController: UIViewController {

    private let course: Course

    init(course: Course) {
        self.course = course
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        return nil
    }

    override func viewDidLoad() {
        super.viewDidLoad()

        title = "Course Details"
        view.backgroundColor = .systemBackground

        let titleLabel = UILabel()
        titleLabel.text = course.title
        titleLabel.font = .boldSystemFont(ofSize: 24)
        titleLabel.numberOfLines = 0

        let instructorLabel = UILabel()
        instructorLabel.text = "Instructor: \(course.instructor)"
        instructorLabel.font = .systemFont(ofSize: 17)

        let descriptionLabel = UILabel()
        descriptionLabel.text = course.description
        descriptionLabel.numberOfLines = 0
        descriptionLabel.font = .systemFont(ofSize: 16)

        let stack = UIStackView(arrangedSubviews: [
            titleLabel,
            instructorLabel,
            descriptionLabel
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
}
