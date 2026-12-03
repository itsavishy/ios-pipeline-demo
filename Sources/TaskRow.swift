import SwiftUI

struct TaskRow: View {
    let task: TodoTask
    let onToggle: () -> Void

    var body: some View {
        HStack(spacing: 12) {
            Button(action: onToggle) {
                Image(systemName: task.isDone ? "checkmark.circle.fill" : "circle")
                    .font(.title2)
                    .foregroundStyle(task.isDone ? .green : .secondary)
            }
            .buttonStyle(.plain)

            Circle()
                .fill(task.priority.color)
                .frame(width: 8, height: 8)

            Text(task.title)
                .strikethrough(task.isDone)
                .foregroundStyle(task.isDone ? .secondary : .primary)

            Spacer()

            Text(task.priority.label)
                .font(.caption2)
                .padding(.horizontal, 8)
                .padding(.vertical, 3)
                .background(task.priority.color.opacity(0.15))
                .foregroundStyle(task.priority.color)
                .clipShape(Capsule())
        }
        .animation(.spring(duration: 0.3), value: task.isDone)
        .padding(.vertical, 4)
    }
}
