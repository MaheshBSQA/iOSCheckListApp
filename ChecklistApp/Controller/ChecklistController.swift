import Foundation
import SwiftUI

@Observable
class ChecklistController {
    var items: [ChecklistItem] = [] {
        didSet {
            saveItems()
        }
    }
    
    private let saveKey = "SavedChecklistItems"
    
    init() {
        loadItems()
    }
    
    //User Actions
    
    func addItem(title: String) {
        let trimmed = title.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }
        
        let newItem = ChecklistItem(title: trimmed)
        items.append(newItem)
    }
    
    func toggleItem(_ item: ChecklistItem) {
        if let index = items.firstIndex(where: { $0.id == item.id }) {
            items[index].isCompleted.toggle()
        }
    }
    
    func deleteItem(at offsets: IndexSet) {
        items.remove(atOffsets: offsets)
    }
    
    // Data Persistence
    
    private func saveItems() {
        if let encoded = try? JSONEncoder().encode(items) {
            UserDefaults.standard.set(encoded, forKey: saveKey)
        }
    }
    
    private func loadItems() {
        if let savedData = UserDefaults.standard.data(forKey: saveKey),
           let decodedItems = try? JSONDecoder().decode([ChecklistItem].self, from: savedData) {
            items = decodedItems
        } else {
            // No Default checklist items added
            items = []
        }
    }
}

