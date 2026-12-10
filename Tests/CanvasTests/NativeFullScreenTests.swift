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

    // MARK: Covering a display

    /// A 1920×1080 display at the origin, menu bar 25 pt: its visible frame starts at y = 25.
    private let display = CGRect(x: 0, y: 0, width: 1920, height: 1080)

    func testAFullDisplayCurtainWindowCoversTheDisplay() {
        XCTAssertTrue(NativeFullScreen.coversDisplay(
            bounds: CGRect(x: 0, y: 0, width: 1920, height: 1080), display: display),
                      "Chromium's full-screen transition window, from the very top")
        XCTAssertTrue(NativeFullScreen.coversDisplay(
            bounds: CGRect(x: 0, y: 0, width: 1922, height: 1081), display: display),
                      "a point or two of rounding either way")
        XCTAssertTrue(NativeFullScreen.coversDisplay(
            bounds: CGRect(x: 1, y: 1, width: 1918, height: 1078), display: display))
    }

    func testACoveringWindowOnASecondaryDisplayCoversIt() {
        let secondary = CGRect(x: 1920, y: 0, width: 1920, height: 1080)
        XCTAssertTrue(NativeFullScreen.coversDisplay(
            bounds: CGRect(x: 1920, y: 0, width: 1920, height: 1080), display: secondary))
        XCTAssertFalse(NativeFullScreen.coversDisplay(
            bounds: CGRect(x: 1920, y: 25, width: 1920, height: 1055), display: secondary),
                       "the same window below that display's menu bar is an ordinary window")
    }

    func testAMaximisedWindowBelowTheMenuBarDoesNotCover() {
        // A ⌘N browser window at full visible size: from y = 25 (below the menu bar) to the
        // bottom of the screen. Full-screen machinery covers from y = 0; this must not read
        // as machinery, or a maximised new window would never be taken in.
        XCTAssertFalse(NativeFullScreen.coversDisplay(
            bounds: CGRect(x: 0, y: 25, width: 1920, height: 1055), display: display))
    }

    func testAnOrdinaryWindowDoesNotCover() {
        XCTAssertFalse(NativeFullScreen.coversDisplay(
            bounds: CGRect(x: 100, y: 100, width: 1200, height: 800), display: display))
        XCTAssertFalse(NativeFullScreen.coversDisplay(
            bounds: CGRect(x: 0, y: 0, width: 1200, height: 800), display: display),
                       "at the top, but far from covering")
        XCTAssertFalse(NativeFullScreen.coversDisplay(
            bounds: CGRect(x: 0, y: 0, width: 1920, height: 800), display: display),
                       "full width, but not full height")
    }

    // MARK: Rejecting an arrival, synchronously

    func testAFullDisplayCurtainArrivalIsRejectedBeforeAnySpaceFlips() {
        // The captured failure: no full-screen Space in front yet, the announced window on
        // none, the entered window on none — only the covering bounds say machinery.
        XCTAssertTrue(NativeFullScreen.rejectsArrival(
            fullScreenSpaceInFront: false, windowInFullScreenSpace: false,
            activeInFullScreenSpace: false, coversDisplay: true))
    }

    func testAnArrivalWhileTheEnteredWindowEntersFullScreenIsRejected() {
        XCTAssertTrue(NativeFullScreen.rejectsArrival(
            fullScreenSpaceInFront: false, windowInFullScreenSpace: false,
            activeInFullScreenSpace: true, coversDisplay: false),
                      "the entered window on its way in: what was announced is its machinery")
    }

    func testAnArrivalOnAFullScreenSpaceIsRejected() {
        XCTAssertTrue(NativeFullScreen.rejectsArrival(
            fullScreenSpaceInFront: true, windowInFullScreenSpace: false,
            activeInFullScreenSpace: false, coversDisplay: false))
        XCTAssertTrue(NativeFullScreen.rejectsArrival(
            fullScreenSpaceInFront: false, windowInFullScreenSpace: true,
            activeInFullScreenSpace: false, coversDisplay: false))
    }

    func testALegitimateNewWindowBelowTheMenuBarIsNotRejected() {
        // ⌘N in the browser in use: no full-screen Space anywhere, ordinary bounds.
        XCTAssertFalse(NativeFullScreen.rejectsArrival(
            fullScreenSpaceInFront: false, windowInFullScreenSpace: false,
            activeInFullScreenSpace: false,
            coversDisplay: NativeFullScreen.coversDisplay(
                bounds: CGRect(x: 80, y: 60, width: 1400, height: 900), display: display)))
        XCTAssertFalse(NativeFullScreen.rejectsArrival(
            fullScreenSpaceInFront: false, windowInFullScreenSpace: false,
            activeInFullScreenSpace: false,
            coversDisplay: NativeFullScreen.coversDisplay(
                bounds: CGRect(x: 0, y: 25, width: 1920, height: 1055), display: display)),
                       "even a maximised ⌘N window, below the menu bar")
    }

    // MARK: Restoring a rejected arrival

    func testARejectedArrivalIsRestoredUnlessItIsItselfFullScreen() {
        XCTAssertTrue(NativeFullScreen.mayRestoreArrival(windowInFullScreenSpace: false, coversDisplay: false),
                      "a legitimately rejected new window goes back where its app opened it")
        XCTAssertFalse(NativeFullScreen.mayRestoreArrival(windowInFullScreenSpace: false, coversDisplay: true),
                       "a transition curtain is never moved back")
        XCTAssertFalse(NativeFullScreen.mayRestoreArrival(windowInFullScreenSpace: true, coversDisplay: false),
                       "a full-screen window is never moved back")
    }

    // MARK: The Accessibility verdict

    func testANamedWindowNotInFullScreenIsAllowed() {
        XCTAssertEqual(NativeFullScreen.arrivalAX(named: true, candidateFullScreen: false,
                                                  activeFullScreen: false, activeInFullScreenSpace: false),
                       .allow, "a ⌘N window the app names among its windows")
    }

    func testASheetOrDialogChildCountsAsNamed() {
        // Sheets and dialogs hang from a named window rather than being named themselves;
        // the caller folds that into `named`, and `attachIfChild` takes them from there.
        XCTAssertEqual(NativeFullScreen.arrivalAX(named: true, candidateFullScreen: false,
                                                  activeFullScreen: false, activeInFullScreenSpace: false),
                       .allow)
    }

    func testAnUnnamedTransitionWindowIsRejected() {
        XCTAssertEqual(NativeFullScreen.arrivalAX(named: false, candidateFullScreen: false,
                                                  activeFullScreen: false, activeInFullScreenSpace: false),
                       .rejectUnnamed,
                       "the app answers and does not name it: transition, curtain or overlay")
    }

    func testAFullScreenCandidateIsRejected() {
        XCTAssertEqual(NativeFullScreen.arrivalAX(named: true, candidateFullScreen: true,
                                                  activeFullScreen: false, activeInFullScreenSpace: false),
                       .rejectFullScreen)
    }

    func testAnActiveWindowEnteringFullScreenRejectsTheArrival() {
        // The entered window's own Accessibility full-screen word, and its Space's alike:
        // either says what was just announced is the transition's machinery.
        XCTAssertEqual(NativeFullScreen.arrivalAX(named: true, candidateFullScreen: false,
                                                  activeFullScreen: true, activeInFullScreenSpace: false),
                       .rejectFullScreen)
        XCTAssertEqual(NativeFullScreen.arrivalAX(named: false, candidateFullScreen: false,
                                                  activeFullScreen: false, activeInFullScreenSpace: true),
                       .rejectFullScreen, "the full-screen word beats even an unnamed verdict")
    }

    func testAnUnansweredAppIsUnknownNotRejected() {
        XCTAssertEqual(NativeFullScreen.arrivalAX(named: nil, candidateFullScreen: false,
                                                  activeFullScreen: false, activeInFullScreenSpace: false),
                       .unknown, "no answer is never taken for a no (`AXWindow.names`)")
        XCTAssertEqual(NativeFullScreen.arrivalAX(named: nil, candidateFullScreen: false,
                                                  activeFullScreen: true, activeInFullScreenSpace: false),
                       .rejectFullScreen, "but the entered window's own word still rejects")
    }
}
