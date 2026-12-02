import SwiftUI

struct LearningCourse: Identifiable, Hashable {
    let id: Int
    let title: String
    let description: String
    let instructor: String
    let duration: String

    static let samples = [
        LearningCourse(id: 1, title: "Swift Basics", description: "Learn variables, types, functions, and operators.", instructor: "Alex Morgan", duration: "3 weeks"),
        LearningCourse(id: 2, title: "SwiftUI Navigation", description: "Build screens and navigate between views.", instructor: "Jamie Lee", duration: "4 weeks"),
        LearningCourse(id: 3, title: "iOS Networking", description: "Connect an iOS app to web APIs.", instructor: "Taylor Smith", duration: "5 weeks"),
        LearningCourse(id: 4, title: "Data Structures", description: "Understand arrays, stacks, queues, and trees.", instructor: "Jordan Kim", duration: "6 weeks")
    ]
}

@main
struct Lab8BNavigationApp: App {
    var body: some Scene {
        WindowGroup {
            CourseHomeView()
        }
    }
}

struct CourseHomeView: View {
    @State private var path = NavigationPath()
    @State private var showingSearch = false

    var body: some View {
        NavigationStack(path: $path) {
            List(LearningCourse.samples) { course in
                NavigationLink(value: course) {
                    VStack(alignment: .leading, spacing: 5) {
                        Text(course.title)
                            .font(.headline)
                        Text(course.description)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                    .padding(.vertical, 5)
                }
            }
            .navigationTitle("Learning Hub")
            .navigationDestination(for: LearningCourse.self) { course in
                CourseNavigationDetailView(course: course)
            }
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showingSearch = true
                    } label: {
                        Image(systemName: "magnifyingglass")
                    }
                    .accessibilityLabel("Search courses")
                }

                ToolbarItem(placement: .topBarLeading) {
                    Button("Home") {
                        path = NavigationPath()
                    }
                }
            }
            .sheet(isPresented: $showingSearch) {
                CourseSearchView()
            }
        }
    }
}

struct CourseNavigationDetailView: View {
    let course: LearningCourse

    var body: some View {
        VStack(alignment: .leading, spacing: 18) {
            Text(course.title)
                .font(.largeTitle.bold())

            Text(course.description)
                .font(.body)

            Divider()

            Label(course.instructor, systemImage: "person")
            Label(course.duration, systemImage: "clock")

            Spacer()

            Text("This detail screen receives the selected LearningCourse model from the navigation link.")
                .font(.footnote)
                .foregroundStyle(.secondary)
        }
        .padding(24)
        .navigationTitle("Course Details")
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct CourseSearchView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var searchText = ""

    private var results: [LearningCourse] {
        guard !searchText.isEmpty else {
            return LearningCourse.samples
        }

        return LearningCourse.samples.filter {
            $0.title.localizedCaseInsensitiveContains(searchText)
        }
    }

    var body: some View {
        NavigationStack {
            List(results) { course in
                VStack(alignment: .leading, spacing: 4) {
                    Text(course.title)
                        .font(.headline)
                    Text(course.description)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
            .searchable(text: $searchText, prompt: "Search courses")
            .navigationTitle("Search")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Done") {
                        dismiss()
                    }
                }
            }
        }
    }
}

#Preview {
    CourseHomeView()
}
