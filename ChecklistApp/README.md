# ChecklistApp (SwiftUI + MVC)

A clean, lightweight iOS checklist application built with **SwiftUI** following the **Model-View-Controller (MVC)** architectural pattern, complete with local data persistence and automated **XCUITest** UI test coverage.

## Features

* **Add Tasks:** Quickly add new checklist items via the top input bar or keyboard Return key.
* **Toggle Completion:** Tap any row to mark a task complete/incomplete with animated checkmark and strikethrough styling.
* **Delete Tasks:** Swipe left on individual items or use the toolbar **Edit** button to remove tasks.
* **Empty State View:** Displays a friendly placeholder when no tasks exist.
* **Local Persistence:** Automatically saves and restores tasks across app launches using `UserDefaults` and `Codable`.


* **Model (`ChecklistItem.swift`):** Defines the `ChecklistItem` struct (`id`, `title`, `isCompleted`) conforming to `Identifiable` and `Codable`.
* **Controller (`ChecklistController.swift`):** Uses Swift's `@Observable` macro to manage state, validate user input, and persist data to `UserDefaults`.
* **View (`ContentView.swift`):** Renders the UI under the `"Your Check list"` navigation header and includes `.accessibilityIdentifier` tags for automated testing.
