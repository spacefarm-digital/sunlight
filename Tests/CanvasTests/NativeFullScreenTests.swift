import XCTest
@testable import Canvas

final class NativeFullScreenTests: XCTestCase {
    // MARK: Entry

    func testAWindowInUseIsLeftUndisturbedInItsFullScreen() {
        XCTAssertEqual(NativeFullScreen.entry(isActiveProxy: true, isHandingOff: false), .leaveUndisturbed,
                       "the entered window: the person is watching it there")
        XCTAssertEqual(NativeFullScreen.entry(isActiveProxy: true, isHandingOff: true), .leaveUndisturbed)
    }

    func testAWindowOnItsWayInIsLeftUndisturbed() {
        XCTAssertEqual(NativeFullScreen.entry(isActiveProxy: false, isHandingOff: true), .leaveUndisturbed,
                       "a handoff under way settles where it settles")
    }

    func testAWindowNotInUseIsMarkedAway() {
        XCTAssertEqual(NativeFullScreen.entry(isActiveProxy: false, isHandingOff: false), .markAway,
                       "off the canvas, its place kept, until it leaves full screen")
    }

    // MARK: Staying entered

    func testAnEnteredWindowInFullScreenIsNotGone() {
        XCTAssertTrue(NativeFullScreen.staysEntered(fullScreenSpaceInFront: true, windowInFullScreenSpace: true))
        XCTAssertTrue(NativeFullScreen.staysEntered(fullScreenSpaceInFront: true, windowInFullScreenSpace: false),
                      "the watcher's word covers the window server lagging a beat behind")
        XCTAssertTrue(NativeFullScreen.staysEntered(fullScreenSpaceInFront: false, windowInFullScreenSpace: true),
                      "Mission Control's overview has neither Space in front: the window itself is asked")
    }

    func testAnEnteredWindowOnNoFullScreenSpaceMayBeGone() {
        XCTAssertFalse(NativeFullScreen.staysEntered(fullScreenSpaceInFront: false, windowInFullScreenSpace: false),
                       "hidden, closed or minimized: the tick may proceed as before")
    }
}
