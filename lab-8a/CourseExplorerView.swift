import SwiftUI

struct Course: Identifiable {
    let id: Int
    let title: String
    let subtitle: String
    let category: String
    let duration: String
    let level: String
    let icon: String
    let color: Color

    static let samples: [Course] = [
        Course(id: 1, title: "Swift Programming", subtitle: "Learn Swift fundamentals", category: "iOS", duration: "4 weeks", level: "Beginner", icon: "swift", color: .orange),
        Course(id: 2, title: "SwiftUI Development", subtitle: "Build modern iOS interfaces", category: "iOS", duration: "6 weeks", level: "Intermediate", icon: "iphone", color: .blue),
        Course(id: 3, title: "Python Basics", subtitle: "Start programming with Python", category: "Programming", duration: "3 weeks", level: "Beginner", icon: "chevron.left.forwardslash.chevron.right", color: .green),
        Course(id: 4, title: "Data Structures", subtitle: "Understand essential algorithms", category: "Programming", duration: "5 weeks", level: "Intermediate", icon: "point.3.connected.trianglepath.dotted", color: .purple),
        Course(id: 5, title: "UI/UX Design", subtitle: "Design user-friendly experiences", category: "Design", duration: "4 weeks", level: "Beginner", icon: "paintpalette", color: .pink)
    ]
}

struct CourseExplorerView: View {

    @State private var selectedCategory = "All"

    private let categories = ["All", "iOS", "Programming", "Design"]

    private var filteredCourses: [Course] {
        if selectedCategory == "All" {
            return Course.samples
        }
        return Course.samples.filter { $0.category == selectedCategory }
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                headerSection
                categorySection

                if filteredCourses.isEmpty {
                    EmptyCoursesView()
                } else {
                    courseList
                }
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Course Explorer")
            .navigationBarTitleDisplayMode(.inline)
        }
    }

    private var headerSection: some View {
        ZStack {
            LinearGradient(
                colors: [.indigo, .blue],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

            VStack(alignment: .leading, spacing: 8) {
                Text("Learn Something New")
                    .font(.title.bold())
                    .foregroundStyle(.white)

                Text("Explore courses and build your skills.")
                    .font(.subheadline)
                    .foregroundStyle(.white.opacity(0.9))

                HStack {
                    Image(systemName: "book.closed.fill")
                    Text("\(Course.samples.count) courses available")
                }
                .font(.caption.bold())
                .foregroundStyle(.white)
                .padding(.top, 4)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(20)
        }
        .frame(height: 145)
    }

    private var categorySection: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 10) {
                ForEach(categories, id: \.self) { category in
                    CategoryChip(
                        title: category,
                        isSelected: selectedCategory == category
                    ) {
                        selectedCategory = category
                    }
                }
            }
            .padding(.horizontal)
            .padding(.vertical, 14)
        }
    }

    private var courseList: some View {
        List {
            Section("Available Courses") {
                ForEach(filteredCourses) { course in
                    NavigationLink {
                        CourseDetailView(course: course)
                    } label: {
                        CourseCardView(course: course)
                    }
                    .listRowInsets(
                        EdgeInsets(top: 8, leading: 12, bottom: 8, trailing: 12)
                    )
                }
            }
        }
        .listStyle(.insetGrouped)
    }
}

struct CategoryChip: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.subheadline.bold())
                .padding(.horizontal, 16)
                .padding(.vertical, 9)
                .background(
                    isSelected ? Color.indigo : Color(.secondarySystemBackground)
                )
                .foregroundStyle(isSelected ? .white : .primary)
                .clipShape(Capsule())
        }
        .buttonStyle(.plain)
    }
}

struct CourseCardView: View {
    let course: Course

    var body: some View {
        HStack(spacing: 14) {
            ZStack {
                RoundedRectangle(cornerRadius: 12)
                    .fill(course.color.opacity(0.15))

                Image(systemName: course.icon)
                    .font(.title2)
                    .foregroundStyle(course.color)
            }
            .frame(width: 58, height: 58)

            VStack(alignment: .leading, spacing: 5) {
                Text(course.title)
                    .font(.headline)
                    .foregroundStyle(.primary)

                Text(course.subtitle)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .lineLimit(2)

                HStack(spacing: 8) {
                    Text(course.category)
                    Text("•")
                    Text(course.duration)
                }
                .font(.caption2)
                .foregroundStyle(.secondary)
            }

            Spacer(minLength: 4)

            Text(course.level)
                .font(.caption2.bold())
                .padding(.horizontal, 8)
                .padding(.vertical, 5)
                .background(course.color.opacity(0.15))
                .foregroundStyle(course.color)
                .clipShape(Capsule())
        }
        .padding(.vertical, 5)
    }
}

struct CourseDetailView: View {
    let course: Course

    var body: some View {
        VStack(spacing: 20) {
            ZStack {
                RoundedRectangle(cornerRadius: 24)
                    .fill(course.color.opacity(0.15))

                Image(systemName: course.icon)
                    .font(.system(size: 65))
                    .foregroundStyle(course.color)
            }
            .frame(height: 180)

            Text(course.title)
                .font(.largeTitle.bold())
                .multilineTextAlignment(.center)

            Text(course.subtitle)
                .font(.body)
                .foregroundStyle(.secondary)

            HStack {
                Label(course.category, systemImage: "tag")
                Spacer()
                Label(course.duration, systemImage: "clock")
            }
            .font(.subheadline)

            HStack {
                Text("Difficulty")
                Spacer()
                Text(course.level)
                    .fontWeight(.semibold)
                    .foregroundStyle(course.color)
            }

            Spacer()

            Text("Start learning and improve your skills with this course.")
                .font(.footnote)
                .foregroundStyle(.secondary)
                .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding(20)
        .navigationTitle("Course Details")
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct EmptyCoursesView: View {
    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: "books.vertical")
                .font(.system(size: 48))
                .foregroundStyle(.secondary)

            Text("No Courses Found")
                .font(.title3.bold())

            Text("There are no courses in this category yet.")
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding(30)
    }
}

#Preview {
    CourseExplorerView()
}
