import XCTest

final class ReflectionUITests: XCTestCase {
    @MainActor
    func testCompleteAndEndEarly() {
        let app = XCUIApplication()
        app.launch()

        let begin = app.buttons["Begin reflection"]
        XCTAssertTrue(begin.waitForExistence(timeout: 5))
        begin.tap()
        app.buttons["Next question"].tap()
        app.buttons["Next question"].tap()
        app.buttons["Close my day"].tap()
        XCTAssertTrue(app.staticTexts["Good night."].exists)
        app.buttons["Return home"].tap()

        begin.tap()
        app.buttons["End reflection"].tap()
        app.buttons["Return home"].tap()
        XCTAssertTrue(begin.exists)
    }
}
