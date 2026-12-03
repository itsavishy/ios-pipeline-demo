import SwiftUI

struct ContentView: View {
    @State private var store = TaskStore()
    @State private var newTaskTitle = ""
    @State private var newTaskPriority: Priority = .medium

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                progressHeader

                if store.tasks.isEmpty {
                    emptyState
                } else {
                    List {
                        ForEach(store.tasks) { task in
                            TaskRow(task: task) {
                                withAnimation {
                                    store.toggle(task)
                                }
                            }
                        }
                        .onDelete { offsets in
                            withAnimation {
                                store.delete(at: offsets)
                            }
                        }
                    }
                    .listStyle(.plain)
                }

                addBar
            }
            .navigationTitle("המשימות שלי")
        }
    }

    private var progressHeader: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text("\(store.completedCount) מתוך \(store.tasks.count) הושלמו")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                Spacer()
            }
            ProgressView(value: store.progress)
                .tint(.blue)
        }
        .padding()
    }

    private var emptyState: some View {
        VStack(spacing: 12) {
            Spacer()
            Image(systemName: "checklist")
                .font(.system(size: 48))
                .foregroundStyle(.tertiary)
            Text("אין משימות כרגע")
                .foregroundStyle(.secondary)
            Spacer()
        }
        .frame(maxWidth: .infinity)
    }

    private var addBar: some View {
        GlassEffectContainer(spacing: 12) {
            VStack(spacing: 8) {
                Picker("עדיפות", selection: $newTaskPriority) {
                    ForEach(Priority.allCases) { priority in
                        Text(priority.label).tag(priority)
                    }
                }
                .pickerStyle(.segmented)

                HStack {
                    TextField("משימה חדשה...", text: $newTaskTitle)
                        .textFieldStyle(.roundedBorder)
                        .onSubmit(addTask)

                    Button(action: addTask) {
                        Image(systemName: "plus")
                            .font(.title3.weight(.semibold))
                            .frame(width: 32, height: 32)
                    }
                    .buttonStyle(.glass)
                    .disabled(newTaskTitle.trimmingCharacters(in: .whitespaces).isEmpty)
                }
            }
            .padding()
            .glassEffect(in: .rect(cornerRadius: 24))
        }
        .padding()
    }

    private func addTask() {
        withAnimation {
            store.add(title: newTaskTitle, priority: newTaskPriority)
        }
        newTaskTitle = ""
    }
}

#Preview {
    ContentView()
}
