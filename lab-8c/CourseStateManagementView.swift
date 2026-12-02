import SwiftUI
import Observation

struct ManagedCourse: Identifiable, Hashable {
    let id: Int
    let title: String
    let description: String
    var isFavourite: Bool
}

@Observable
final class CourseStore {
    var courses: [ManagedCourse] = [
        ManagedCourse(id: 1, title: "Swift Basics", description: "Learn Swift variables, functions and types.", isFavourite: false),
        ManagedCourse(id: 2, title: "SwiftUI", description: "Build modern interfaces with SwiftUI.", isFavourite: true),
        ManagedCourse(id: 3, title: "Networking", description: "Connect apps to web APIs.", isFavourite: false),
        ManagedCourse(id: 4, title: "Data Structures", description: "Learn arrays, stacks and trees.", isFavourite: false)
    ]

    func toggleFavourite(for courseID: Int) {
        guard let index = courses.firstIndex(where: { $0.id == courseID }) else {
            return
        }

        courses[index].isFavourite.toggle()
    }
}

struct CourseStateRootView: View {
    @State private var store = CourseStore()
    @State private var searchText = ""
    @State private var showFavouritesOnly = false

    private var filteredCourses: [ManagedCourse] {
        store.courses.filter { course in
            let matchesSearch = searchText.isEmpty ||
                course.title.localizedCaseInsensitiveContains(searchText)

            let matchesFavourite = !showFavouritesOnly || course.isFavourite

            return matchesSearch && matchesFavourite
        }
    }

    var body: some View {
        NavigationStack {
            VStack {
                Toggle("Show favourites only", isOn: $showFavouritesOnly)
                    .padding(.horizontal)

                List(filteredCourses) { course in
                    NavigationLink {
                        CourseStateDetailView(
                            course: course,
                            store: store
                        )
                    } label: {
                        CourseStateRow(
                            course: course,
                            onFavouriteTap: {
                                store.toggleFavourite(for: course.id)
                            }
                        )
                    }
                }
                .overlay {
                    if filteredCourses.isEmpty {
                        ContentUnavailableView(
                            "No Courses Found",
                            systemImage: "book",
                            description: Text("Try another search or favourite filter.")
                        )
                    }
                }
            }
            .navigationTitle("My Courses")
            .searchable(text: $searchText)
        }
    }
}

struct CourseStateRow: View {
    let course: ManagedCourse
    let onFavouriteTap: () -> Void

    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 5) {
                Text(course.title)
                    .font(.headline)
                Text(course.description)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Spacer()

            Button(action: onFavouriteTap) {
                Image(systemName: course.isFavourite ? "heart.fill" : "heart")
                    .foregroundStyle(.red)
            }
            .buttonStyle(.plain)
            .accessibilityLabel(course.isFavourite ? "Remove favourite" : "Add favourite")
        }
        .padding(.vertical, 5)
    }
}

struct CourseStateDetailView: View {
    let course: ManagedCourse
    let store: CourseStore

    private var currentCourse: ManagedCourse {
        store.courses.first(where: { $0.id == course.id }) ?? course
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text(currentCourse.title)
                .font(.largeTitle.bold())

            Text(currentCourse.description)

            Button {
                store.toggleFavourite(for: course.id)
            } label: {
                Label(
                    currentCourse.isFavourite ? "Remove Favourite" : "Add Favourite",
                    systemImage: currentCourse.isFavourite ? "heart.fill" : "heart"
                )
            }
            .buttonStyle(.borderedProminent)

            Text(currentCourse.isFavourite
                 ? "This course is in your favourites."
                 : "This course is not in your favourites.")
                .foregroundStyle(.secondary)

            Spacer()
        }
        .padding()
        .navigationTitle("Course Details")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    CourseStateRootView()
}
