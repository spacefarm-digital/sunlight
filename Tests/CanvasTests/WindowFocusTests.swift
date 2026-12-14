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

    func testNewFocusDuringFirstPreviewSupersedesTheOriginalWindow() {
        var focus = WindowFocus()
        let first = focus.wait(for: 101)
        XCTAssertTrue(focus.isWaiting(for: 101, read: first))
        focus.advance()
        XCTAssertFalse(focus.isWaiting(for: 101, read: first))
        XCTAssertTrue(focus.isWaiting(for: 101, read: focus.revision))
        focus.clearWait()
        XCTAssertFalse(focus.isWaiting(for: 101, read: focus.revision))
    }

    func testRetryAndSwitchingAppsInvalidateThePreviousPreview() {
        var focus = WindowFocus()
        let first = focus.wait(for: 101)
        let retry = focus.wait(for: 101)
        XCTAssertFalse(focus.isWaiting(for: 101, read: first))
        let next = focus.wait(for: 202)
        XCTAssertFalse(focus.isWaiting(for: 101, read: retry))
        XCTAssertFalse(focus.isWaiting(for: 101, read: next))
        XCTAssertTrue(focus.isWaiting(for: 202, read: next))
    }
}
