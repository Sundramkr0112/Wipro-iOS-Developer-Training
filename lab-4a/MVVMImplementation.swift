import SwiftUI
import Combine

struct MVVMTask: Identifiable {
    let id = UUID()
    var title: String
    var isCompleted = false
}

enum MVVMTaskFilter: String, CaseIterable {
    case all = "All"
    case active = "Active"
    case completed = "Completed"
}

final class TaskViewModel: ObservableObject {
    @Published private(set) var tasks: [MVVMTask] = []
    @Published var selectedFilter: MVVMTaskFilter = .all
    @Published var errorMessage = ""

    var filteredTasks: [MVVMTask] {
        switch selectedFilter {
        case .all:
            return tasks
        case .active:
            return tasks.filter { !$0.isCompleted }
        case .completed:
            return tasks.filter { $0.isCompleted }
        }
    }

    func addTask(_ title: String) {
        let cleanedTitle = title.trimmingCharacters(in: .whitespacesAndNewlines)

        guard !cleanedTitle.isEmpty else {
            errorMessage = "Task name cannot be empty."
            return
        }

        errorMessage = ""
        tasks.append(MVVMTask(title: cleanedTitle))
    }

    func toggleTask(_ task: MVVMTask) {
        guard let index = tasks.firstIndex(where: { $0.id == task.id }) else {
            return
        }

        tasks[index].isCompleted.toggle()
    }

    func deleteTasks(at offsets: IndexSet) {
        let ids = offsets.map { filteredTasks[$0].id }
        tasks.removeAll { ids.contains($0.id) }
    }
}

struct MVVMTaskListView: View {
    @StateObject private var viewModel = TaskViewModel()
    @State private var newTask = ""

    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                HStack {
                    TextField("Enter a task", text: $newTask)
                        .textFieldStyle(.roundedBorder)

                    Button("Add") {
                        viewModel.addTask(newTask)
                        newTask = ""
                    }
                    .buttonStyle(.borderedProminent)
                }

                Picker("Filter", selection: $viewModel.selectedFilter) {
                    ForEach(MVVMTaskFilter.allCases, id: \.self) { filter in
                        Text(filter.rawValue).tag(filter)
                    }
                }
                .pickerStyle(.segmented)

                if !viewModel.errorMessage.isEmpty {
                    Text(viewModel.errorMessage)
                        .foregroundStyle(.red)
                }

                List {
                    ForEach(viewModel.filteredTasks) { task in
                        HStack {
                            Button {
                                viewModel.toggleTask(task)
                            } label: {
                                Image(systemName: task.isCompleted
                                      ? "checkmark.circle.fill"
                                      : "circle")
                            }
                            .buttonStyle(.plain)

                            Text(task.title)
                                .strikethrough(task.isCompleted)
                        }
                    }
                    .onDelete(perform: viewModel.deleteTasks)
                }
            }
            .padding()
            .navigationTitle("MVVM Task Manager")
        }
    }
}

#Preview {
    MVVMTaskListView()
}
