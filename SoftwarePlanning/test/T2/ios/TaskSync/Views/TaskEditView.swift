import SwiftUI

struct TaskEditView: View {
    @EnvironmentObject private var model: TaskListModel
    @Environment(\.dismiss) private var dismiss

    @State private var title: String
    @State private var notes: String
    @State private var done: Bool

    private let task: TaskItem

    init(task: TaskItem) {
        self.task = task
        _title = State(initialValue: task.title)
        _notes = State(initialValue: task.notes)
        _done = State(initialValue: task.done)
    }

    var body: some View {
        Form {
            Section("Task") {
                TextField("Title", text: $title, axis: .vertical)
                TextField("Notes", text: $notes, axis: .vertical)
            }
            Section {
                Toggle("Done", isOn: $done)
            }
        }
        .navigationTitle("Edit Task")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .cancellationAction) {
                Button("Cancel") { dismiss() }
            }
            ToolbarItem(placement: .confirmationAction) {
                Button("Save") {
                    var updated = task
                    updated.title = title
                    updated.notes = notes
                    updated.done = done
                    Task {
                        await model.update(updated)
                        dismiss()
                    }
                }
                .disabled(title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
            }
        }
    }
}
