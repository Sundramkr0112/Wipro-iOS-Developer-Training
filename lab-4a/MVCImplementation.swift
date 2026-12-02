import UIKit

struct MVCToDoItem {
    let id: UUID
    var title: String
    var isCompleted: Bool

    init(title: String) {
        self.id = UUID()
        self.title = title
        self.isCompleted = false
    }
}

enum TaskFilter {
    case all
    case active
    case completed
}

class MVCToDoModel {
    private(set) var tasks: [MVCToDoItem] = []

    func addTask(_ title: String) -> Bool {
        let cleanedTitle = title.trimmingCharacters(in: .whitespacesAndNewlines)

        guard !cleanedTitle.isEmpty else {
            return false
        }

        tasks.append(MVCToDoItem(title: cleanedTitle))
        return true
    }

    func toggleTask(at index: Int) {
        guard tasks.indices.contains(index) else { return }
        tasks[index].isCompleted.toggle()
    }

    func deleteTask(at index: Int) {
        guard tasks.indices.contains(index) else { return }
        tasks.remove(at: index)
    }

    func filteredTasks(_ filter: TaskFilter) -> [MVCToDoItem] {
        switch filter {
        case .all:
            return tasks
        case .active:
            return tasks.filter { !$0.isCompleted }
        case .completed:
            return tasks.filter { $0.isCompleted }
        }
    }
}

class MVCToDoView: UIView {
    let titleLabel = UILabel()
    let addButton = UIButton(type: .system)
    let filterControl = UISegmentedControl(items: ["All", "Active", "Completed"])
    let tableView = UITableView()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupView()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupView()
    }

    private func setupView() {
        backgroundColor = .systemBackground

        titleLabel.text = "MVC Task Manager"
        titleLabel.font = .boldSystemFont(ofSize: 26)
        titleLabel.textAlignment = .center

        addButton.setTitle("Add Task", for: .normal)
        filterControl.selectedSegmentIndex = 0

        let stack = UIStackView(arrangedSubviews: [
            titleLabel,
            addButton,
            filterControl,
            tableView
        ])

        stack.axis = .vertical
        stack.spacing = 16
        stack.translatesAutoresizingMaskIntoConstraints = false

        addSubview(stack)

        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(
                equalTo: safeAreaLayoutGuide.topAnchor,
                constant: 20
            ),
            stack.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            stack.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
            stack.bottomAnchor.constraint(equalTo: safeAreaLayoutGuide.bottomAnchor)
        ])
    }
}

class MVCToDoViewController: UIViewController,
                             UITableViewDataSource,
                             UITableViewDelegate {

    private let model = MVCToDoModel()
    private let taskView = MVCToDoView()
    private var visibleTasks: [MVCToDoItem] = []
    private var currentFilter: TaskFilter = .all

    override func loadView() {
        view = taskView
    }

    override func viewDidLoad() {
        super.viewDidLoad()

        taskView.tableView.dataSource = self
        taskView.tableView.delegate = self
        taskView.tableView.register(
            UITableViewCell.self,
            forCellReuseIdentifier: "TaskCell"
        )

        taskView.addButton.addTarget(
            self,
            action: #selector(addTaskTapped),
            for: .touchUpInside
        )

        taskView.filterControl.addTarget(
            self,
            action: #selector(filterChanged),
            for: .valueChanged
        )

        refreshTasks()
    }

    private func refreshTasks() {
        visibleTasks = model.filteredTasks(currentFilter)
        taskView.tableView.reloadData()
    }

    @objc private func addTaskTapped() {
        let alert = UIAlertController(
            title: "New Task",
            message: "Enter a task name",
            preferredStyle: .alert
        )

        alert.addTextField()

        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))

        alert.addAction(UIAlertAction(title: "Add", style: .default) {
            [weak self] _ in

            guard let self = self else { return }
            let title = alert.textFields?.first?.text ?? ""

            if !self.model.addTask(title) {
                self.showMessage("Task name cannot be empty.")
            } else {
                self.refreshTasks()
            }
        })

        present(alert, animated: true)
    }

    @objc private func filterChanged() {
        switch taskView.filterControl.selectedSegmentIndex {
        case 1:
            currentFilter = .active
        case 2:
            currentFilter = .completed
        default:
            currentFilter = .all
        }

        refreshTasks()
    }

    private func showMessage(_ message: String) {
        let alert = UIAlertController(
            title: "Notice",
            message: message,
            preferredStyle: .alert
        )

        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }

    func tableView(_ tableView: UITableView,
                   numberOfRowsInSection section: Int) -> Int {
        return visibleTasks.count
    }

    func tableView(_ tableView: UITableView,
                   cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(
            withIdentifier: "TaskCell",
            for: indexPath
        )

        let task = visibleTasks[indexPath.row]
        cell.textLabel?.text = task.title
        cell.accessoryType = task.isCompleted ? .checkmark : .none

        return cell
    }

    func tableView(_ tableView: UITableView,
                   didSelectRowAt indexPath: IndexPath) {
        let selectedTask = visibleTasks[indexPath.row]

        guard let originalIndex = model.tasks.firstIndex(
            where: { $0.id == selectedTask.id }
        ) else { return }

        model.toggleTask(at: originalIndex)
        refreshTasks()
        tableView.deselectRow(at: indexPath, animated: true)
    }

    func tableView(_ tableView: UITableView,
                   commit editingStyle: UITableViewCell.EditingStyle,
                   forRowAt indexPath: IndexPath) {
        if editingStyle == .delete {
            let selectedTask = visibleTasks[indexPath.row]

            guard let originalIndex = model.tasks.firstIndex(
                where: { $0.id == selectedTask.id }
            ) else { return }

            model.deleteTask(at: originalIndex)
            refreshTasks()
        }
    }
}
