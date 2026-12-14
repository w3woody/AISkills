import SwiftUI

struct TaskListView: View {
    @EnvironmentObject private var model: TaskListModel
    @State private var showingAddSheet = false
    @State private var newTaskTitle = ""

    var body: some View {
        NavigationStack {
            content
                .navigationTitle("TaskSync")
                .toolbar {
                    ToolbarItem(placement: .topBarTrailing) {
                        Button {
                            Task { await model.syncNow() }
                        } label: {
                            if model.isSyncing {
                                ProgressView()
                            } else {
                                Image(systemName: "arrow.triangle.2.circlepath")
                            }
                        }
                        .disabled(model.isSyncing)
                        .accessibilityLabel("Sync")
                    }
                    ToolbarItem(placement: .topBarTrailing) {
                        Button {
                            showingAddSheet = true
                        } label: {
                            Image(systemName: "plus")
                        }
                        .accessibilityLabel("Add task")
                    }
                }
                .safeAreaInset(edge: .top, spacing: 0) {
                    if let message = model.lastError {
                        ErrorBanner(message: message) {
                            model.lastError = nil
                        }
                    }
                }
                .task {
                    // The app assumes it can reach the server at launch.
                    await model.syncNow()
                }
                .refreshable {
                    await model.syncNow()
                }
                .sheet(isPresented: $showingAddSheet) {
                    addTaskSheet
                }
        }
    }

    @ViewBuilder
    private var content: some View {
        if model.tasks.isEmpty {
            ContentUnavailableView {
                Label("No tasks", systemImage: "checklist")
            } description: {
                Text("Add a task, or pull what is on the server with Sync.")
            }
        } else {
            List {
                ForEach(model.tasks) { task in
                    NavigationLink {
                        TaskEditView(task: task)
                    } label: {
                        TaskRow(task: task) {
                            Task { await model.toggle(task) }
                        }
                    }
                    .swipeActions {
                        Button(role: .destructive) {
                            Task { await model.delete(task) }
                        } label: {
                            Label("Delete", systemImage: "trash")
                        }
                    }
                }
            }
        }
    }

    private var addTaskSheet: some View {
        NavigationStack {
            Form {
                TextField("Task title", text: $newTaskTitle, axis: .vertical)
            }
            .navigationTitle("New Task")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        showingAddSheet = false
                        newTaskTitle = ""
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Add") {
                        let title = newTaskTitle
                        Task {
                            await model.addTask(title: title)
                            showingAddSheet = false
                            newTaskTitle = ""
                        }
                    }
                    .disabled(newTaskTitle
                        .trimmingCharacters(in: .whitespacesAndNewlines)
                        .isEmpty)
                }
            }
        }
    }
}

private struct ErrorBanner: View {
    let message: String
    let onDismiss: () -> Void

    var body: some View {
        HStack(spacing: 8) {
            Image(systemName: "exclamationmark.triangle.fill")
            Text(message)
                .font(.footnote)
            Spacer()
            Button(action: onDismiss) {
                Image(systemName: "xmark.circle.fill")
            }
        }
        .padding(.horizontal)
        .padding(.vertical, 10)
        .background(.red.opacity(0.92))
        .foregroundStyle(.white)
    }
}
