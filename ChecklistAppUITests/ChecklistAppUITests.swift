
import XCTest

final class ChecklistAppUITests: XCTestCase {
    
    var app: XCUIApplication!

    override func setUpWithError() throws {
        // In UI tests it is usually best to stop immediately when a failure occurs.
        continueAfterFailure = false

        // In UI tests it’s important to set the initial state - such as interface orientation - required for your tests before they run. The setUp method is a good place to do this.
        
        app = XCUIApplication()
        app.launch()
                
        // Clean up any existing tasks from UserDefaults before each test runs
        clearExistingTasks()
    }

    override func tearDownWithError() throws {
        app = nil
    }

    private func clearExistingTasks() {
           let editButton = app.buttons["editListButton"]
           if editButton.exists {
               editButton.tap()
               while app.buttons.matching(NSPredicate(format: "label BEGINSWITH 'Delete'")).count > 0 {
                   app.buttons.matching(NSPredicate(format: "label BEGINSWITH 'Delete'")).firstMatch.tap()
                   app.buttons["Delete"].tap()
               }
               if app.buttons["Done"].exists {
                   app.buttons["Done"].tap()
               }
           }
       }
    
    func testInitialEmptyStateAndHeading() throws {
            // Verify top navigation heading
            XCTAssertTrue(app.navigationBars["My Checklist"].exists)
            
            // Verify empty state view is visible
            XCTAssertTrue(app.staticTexts["No Tasks Yet"].exists)
            
            // Verify Add button is disabled when text field is empty
            let addButton = app.buttons["addTaskButton"]
            XCTAssertFalse(addButton.isEnabled)
        }
    
    func testAddTask() throws {
            let inputField = app.textFields["taskNameInputField"]
            let addButton = app.buttons["addTaskButton"]
            
            // Type a new task
            inputField.tap()
            inputField.typeText("Buy Mac laptop")
            
            // Verify Add button becomes enabled and tap it
            XCTAssertTrue(addButton.isEnabled)
            addButton.tap()
            
            // Verify the new task appears in the list and empty state disappears
            XCTAssertTrue(app.staticTexts["Buy Mac laptop"].exists)
            XCTAssertFalse(app.staticTexts["No Tasks Yet"].exists)
        }
    
    func testToggleTaskCompletion() throws {
            let inputField = app.textFields["taskNameInputField"]
            inputField.tap()
            inputField.typeText("Walk the dog")
            app.buttons["addTaskButton"].tap()
            
            let taskText = app.staticTexts["Walk the dog"]
            XCTAssertTrue(taskText.exists)
            
            // Verify task starts incomplete
            XCTAssertTrue(app.images["incompleteIcon"].exists)
            
            // Tap row to complete task
            taskText.tap()
            XCTAssertTrue(app.images["completedIcon"].exists)
            
            // Tap again to mark incomplete
            taskText.tap()
            XCTAssertTrue(app.images["incompleteIcon"].exists)
        }
    
    func testDeleteTask() throws {
            let inputField = app.textFields["taskNameInputField"]
            inputField.tap()
            inputField.typeText("Read a book")
            app.buttons["addTaskButton"].tap()
            
            let taskText = app.staticTexts["Read a book"]
            XCTAssertTrue(taskText.exists)
            
            // Swipe left on the task row and tap Delete
            taskText.swipeLeft()
            app.buttons["Delete"].tap()
            
            // Verify task is removed and empty state returns
            XCTAssertFalse(taskText.exists)
            XCTAssertTrue(app.staticTexts["No Tasks Yet"].exists)
        }
}
