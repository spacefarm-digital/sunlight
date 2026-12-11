import XCTest
@testable import Canvas

final class WindowFocusTests: XCTestCase {
    func testReturningToEnteredWindowSupersedesUnreadSibling() {
        var focus = WindowFocus()
        let b = focus.advance()
        let a = focus.advance()
        XCTAssertFalse(focus.shouldEnter(2, current: 1, read: b))
        XCTAssertFalse(focus.shouldEnter(1, current: 1, read: a))
    }

    func testFocusChangesWhileWaitingForProxy() {
        var focus = WindowFocus()
        let b = focus.advance()
        XCTAssertTrue(focus.shouldEnter(2, current: 1, read: b))
        let c = focus.advance()
        XCTAssertFalse(focus.shouldEnter(2, current: 1, read: b))
        XCTAssertTrue(focus.shouldEnter(3, current: 1, read: c))
    }

    func testLeavingAndReenteringTheSameAppDropsOldReads() {
        var focus = WindowFocus()
        let old = focus.advance()
        focus.advance()
        XCTAssertFalse(focus.shouldEnter(2, current: nil, read: old))
        XCTAssertFalse(focus.shouldEnter(2, current: 1, read: old))
    }
}
