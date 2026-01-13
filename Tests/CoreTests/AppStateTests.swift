import XCTest
@testable import Core

final class AppStateTests: XCTestCase {
    func testAppStateDefaults() {
        let state = AppState()
        XCTAssertEqual(state.authState, .loggedOut)
        XCTAssertNil(state.deepLink)
        XCTAssertFalse(state.isOffline)
    }

    func testAppErrorDescription() {
        let error = AppError.validation(message: "Invalid")
        XCTAssertEqual(error.errorDescription, "Invalid")
    }
}
