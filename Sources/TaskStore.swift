import Foundation

@Observable
final class TaskStore {
    var tasks: [TodoTask] = [
        TodoTask(title: "להגדיר GitHub Actions", isDone: true, priority: .high),
        TodoTask(title: "לבנות IPA בלי Xcode מקומי", priority: .high),
        TodoTask(title: "להתקין על האייפון", priority: .medium),
        TodoTask(title: "לשתות קפה", isDone: true, priority: .low)
    ]

    var completedCount: Int {
        tasks.filter(\.isDone).count
    }

    var progress: Double {
        guard !tasks.isEmpty else { return 0 }
        return Double(completedCount) / Double(tasks.count)
    }

    func add(title: String, priority: Priority) {
        let trimmed = title.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }
        tasks.append(TodoTask(title: trimmed, priority: priority))
    }

    func toggle(_ task: TodoTask) {
        guard let index = tasks.firstIndex(of: task) else { return }
        tasks[index].isDone.toggle()
    }

    func delete(at offsets: IndexSet) {
        tasks.remove(atOffsets: offsets)
    }
}
