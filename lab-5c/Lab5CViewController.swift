import UIKit

struct CourseDetail: Sendable {
    let id: Int
    let name: String
    let duration: String
}

enum CourseError: Error, Sendable {
    case unavailable
}

enum CourseResult: Sendable {
    case success(CourseDetail)
    case failure(Int)
}

@MainActor
final class Lab5CViewController: UIViewController {

    private let resultLabel = UILabel()
    private let startButton = UIButton(type: .system)

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Task Groups Demo"
        view.backgroundColor = .systemBackground
        setupUI()
    }

    private func setupUI() {
        resultLabel.text = "Compare sequential and concurrent fetching"
        resultLabel.textAlignment = .center
        resultLabel.numberOfLines = 0

        startButton.setTitle("Start Comparison", for: .normal)
        startButton.addTarget(
            self,
            action: #selector(startComparison),
            for: .touchUpInside
        )

        let stack = UIStackView(arrangedSubviews: [
            resultLabel,
            startButton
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

    @objc private func startComparison() {
        startButton.isEnabled = false
        resultLabel.text = "Fetching course details..."

        Task {
            let sequentialStart = Date()
            let sequential = await fetchSequentially()
            let sequentialTime = Date().timeIntervalSince(sequentialStart)

            let concurrentStart = Date()
            let concurrent = await fetchConcurrently()
            let concurrentTime = Date().timeIntervalSince(concurrentStart)

            let successfulCourses = concurrent.compactMap { result -> CourseDetail? in
                if case let .success(course) = result {
                    return course
                }
                return nil
            }

            let failedIDs = concurrent.compactMap { result -> Int? in
                if case let .failure(id) = result {
                    return id
                }
                return nil
            }

            let courseNames = successfulCourses
                .map { "\($0.id): \($0.name) (\($0.duration))" }
                .joined(separator: "\n")

            resultLabel.text = """
            Sequential: \(String(format: "%.2f", sequentialTime)) seconds
            Concurrent: \(String(format: "%.2f", concurrentTime)) seconds

            Successful courses:
            \(courseNames)

            Failed course IDs: \(failedIDs)
            Sequential results: \(sequential.count)
            """

            startButton.isEnabled = true
        }
    }

    private func fetchSequentially() async -> [CourseResult] {
        var results: [CourseResult] = []

        for id in 1...4 {
            do {
                let course = try await fetchCourse(id: id)
                results.append(.success(course))
            } catch {
                results.append(.failure(id))
            }
        }

        return results
    }

    private func fetchConcurrently() async -> [CourseResult] {
        await withTaskGroup(of: CourseResult.self) { group in
            for id in 1...4 {
                group.addTask {
                    do {
                        let course = try await fetchCourse(id: id)
                        return .success(course)
                    } catch {
                        return .failure(id)
                    }
                }
            }

            var results: [CourseResult] = []

            for await result in group {
                results.append(result)
            }

            return results.sorted { lhs, rhs in
                func courseID(_ result: CourseResult) -> Int {
                    switch result {
                    case .success(let course):
                        return course.id
                    case .failure(let id):
                        return id
                    }
                }

                return courseID(lhs) < courseID(rhs)
            }
        }
    }
}

