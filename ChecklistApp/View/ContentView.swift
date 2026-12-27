import SwiftUI

struct ContentView: View {
    // Initialize the Controller
    @State private var controller = ChecklistController()
    @State private var newTaskTitle: String = ""
    
    var body: some View {
        NavigationStack {
            VStack {
                // Input to add new items
                HStack {
                    TextField("Enter new task...", text: $newTaskTitle)
                        .textFieldStyle(.roundedBorder)
                        .accessibilityIdentifier("taskNameInputField")
                        .onSubmit {
                            addNewTask()
                        }
                    
                    Button(action: addNewTask) {
                        Image(systemName: "plus.circle.fill")
                            .font(.title2)
                    }
                    .disabled(newTaskTitle.trimmingCharacters(in: .whitespaces).isEmpty)
                    .accessibilityIdentifier("addTaskButton")
                }
                .padding()
                
                // Checklist display
                if controller.items.isEmpty {
                    ContentUnavailableView(
                        "No Tasks Yet",
                        systemImage: "checklist",
                        description: Text("Add a task above to get started.")
                    )
                    .accessibilityIdentifier("emptyStateView")
                } else {
                    List {
                        ForEach(controller.items) { item in
                            HStack {
                                Image(systemName: item.isCompleted ? "checkmark.circle.fill" : "circle")
                                    .foregroundColor(item.isCompleted ? .green : .gray)
                                    .font(.title3)
                                    .accessibilityIdentifier(item.isCompleted ? "completedIcon" : "incompleteIcon")
                                
                                Text(item.title)
                                    .strikethrough(item.isCompleted, color: .gray)
                                    .foregroundColor(item.isCompleted ? .gray : .primary)
                                
                                Spacer()
                            }
                            .contentShape(Rectangle()) // Makes the entire row tappable
                            .accessibilityIdentifier("checklistRow_\(item.title)")
                            .onTapGesture {
                                withAnimation {
                                    controller.toggleItem(item)
                                }
                            }
                        }
                        .onDelete(perform: controller.deleteItem)
                    }
                    .listStyle(.insetGrouped)
                    .accessibilityIdentifier("checklistList")
                }
            }
            .navigationTitle("My Checklist")
            .toolbar {
                if !controller.items.isEmpty {
                                    EditButton()
                                        .accessibilityIdentifier("editListButton")
                                }
            }
        }
    }
    
    private func addNewTask() {
        controller.addItem(title: newTaskTitle)
        newTaskTitle = ""
    }
}

#Preview {
    ContentView()
}

