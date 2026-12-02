import Foundation

struct CourseDetail: Sendable {
    let id: Int
    let title: String
}

enum CourseFetchResult: Sendable {
    case success(CourseDetail)
    case failure(Int, String)
}

func fetchCourse(id: Int) async -> CourseFetchResult {
    do {
        let delay = UInt64(id) * 500_000_000
        try await Task.sleep(nanoseconds: delay)
        try Task.checkCancellation()

        if id == 3 {
            return .failure(id, "Course server error")
        }

        let course = CourseDetail(
            id: id,
            title: "Swift Course \(id)"
        )

        return .success(course)
    } catch is CancellationError {
        return .failure(id, "Request cancelled")
    } catch {
        return .failure(id, "Unknown error")
    }
}

func fetchSequentially(ids: [Int]) async -> [CourseFetchResult] {
    var results: [CourseFetchResult] = []

    for id in ids {
        let result = await fetchCourse(id: id)
        results.append(result)
    }

    return results
}

func fetchConcurrently(ids: [Int]) async -> [CourseFetchResult] {
    await withTaskGroup(of: CourseFetchResult.self) { group in
        for id in ids {
            group.addTask {
                await fetchCourse(id: id)
            }
        }

        var results: [CourseFetchResult] = []

        for await result in group {
            results.append(result)
        }

        return results
    }
}

func displayResults(_ results: [CourseFetchResult]) {
    for result in results {
        switch result {
        case .success(let course):
            print("SUCCESS: \(course.id) - \(course.title)")

        case .failure(let id, let message):
            print("FAILED: Course \(id) - \(message)")
        }
    }
}

@main
struct TaskGroupDemo {
    static func main() async {
        let courseIDs = [1, 2, 3, 4]

        print("SEQUENTIAL FETCH")

        let sequentialStart = Date()
        let sequentialResults = await fetchSequentially(ids: courseIDs)
        let sequentialTime = Date().timeIntervalSince(sequentialStart)

        displayResults(sequentialResults)
        print("Sequential time: \(sequentialTime) seconds")

        print("\nCONCURRENT FETCH")

        let concurrentStart = Date()
        let concurrentResults = await fetchConcurrently(ids: courseIDs)
        let concurrentTime = Date().timeIntervalSince(concurrentStart)

        displayResults(concurrentResults)
        print("Concurrent time: \(concurrentTime) seconds")

        print("\nTIMING COMPARISON")
        print("Sequential: \(sequentialTime) seconds")
        print("Concurrent: \(concurrentTime) seconds")

        print("\nFAILURE POLICY")
        print("One failed course does not discard successful course results.")
    }
}
