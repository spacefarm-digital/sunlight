import XCTest
@testable import Canvas

/// The stock-opcode lifts above the canvas (`liftToFront`, `lowerLifted`) and the launch hold
/// (`mayHoldBehindCanvas`): only a lift from the normal level is sent and recorded, only a window
/// still its app's at the front level is put back, and a window still fading in at alpha 0 is held
/// behind the canvas, not lifted in front of it.
final class FrontLiftTests: XCTestCase {
    // MARK: mayHoldBehindCanvas

    func testAlphaZeroFocusedWindowIsHeldBehindTheCanvas() {
        // Chrome/Helium open a window at alpha 0 for a few frames: as visible it is not canvas
        // material, but it is on its way, so the launch is held behind the canvas.
        XCTAssertTrue(CanvasController.mayHoldBehindCanvasDecision(knownWindowless: false, hasCanvasWindow: false,
                                                                   focusedAlpha: 0, focusedIsMaterial: true))
        XCTAssertTrue(CanvasController.mayHoldBehindCanvasDecision(knownWindowless: false, hasCanvasWindow: false,
                                                                   focusedAlpha: 0, focusedIsMaterial: false))
    }

    func testVisibleFocusedWindowIsHeldOnlyIfItIsCanvasMaterial() {
        XCTAssertTrue(CanvasController.mayHoldBehindCanvasDecision(knownWindowless: false, hasCanvasWindow: false,
                                                                   focusedAlpha: 1, focusedIsMaterial: true))
        XCTAssertFalse(CanvasController.mayHoldBehindCanvasDecision(knownWindowless: false, hasCanvasWindow: false,
                                                                    focusedAlpha: 1, focusedIsMaterial: false))
        XCTAssertFalse(CanvasController.mayHoldBehindCanvasDecision(knownWindowless: false, hasCanvasWindow: false,
                                                                    focusedAlpha: 0.5, focusedIsMaterial: false))
    }

    func testMissingFocusedWindowIsHeld() {
        XCTAssertTrue(CanvasController.mayHoldBehindCanvasDecision(knownWindowless: false, hasCanvasWindow: false,
                                                                   focusedAlpha: nil, focusedIsMaterial: false))
    }

    func testKnownWindowlessWithoutACanvasWindowIsNotHeld() {
        XCTAssertFalse(CanvasController.mayHoldBehindCanvasDecision(knownWindowless: true, hasCanvasWindow: false,
                                                                    focusedAlpha: nil, focusedIsMaterial: false))
        XCTAssertFalse(CanvasController.mayHoldBehindCanvasDecision(knownWindowless: true, hasCanvasWindow: false,
                                                                    focusedAlpha: 0, focusedIsMaterial: true))
        XCTAssertFalse(CanvasController.mayHoldBehindCanvasDecision(knownWindowless: true, hasCanvasWindow: false,
                                                                    focusedAlpha: 1, focusedIsMaterial: true))
        // With a canvas window after all, the app is like any other: the focused window decides.
        XCTAssertTrue(CanvasController.mayHoldBehindCanvasDecision(knownWindowless: true, hasCanvasWindow: true,
                                                                   focusedAlpha: 1, focusedIsMaterial: true))
        XCTAssertFalse(CanvasController.mayHoldBehindCanvasDecision(knownWindowless: true, hasCanvasWindow: true,
                                                                    focusedAlpha: 1, focusedIsMaterial: false))
    }

    // MARK: Lift recording

    func testOnlyALiftFromTheNormalLevelGoesOut() {
        XCTAssertTrue(CanvasController.shouldLiftToFront(fromLayer: 0))
        XCTAssertFalse(CanvasController.shouldLiftToFront(fromLayer: 1))   // the canvas's level: a lease owns it
        XCTAssertFalse(CanvasController.shouldLiftToFront(fromLayer: 2))   // the front level: already lifted
        XCTAssertFalse(CanvasController.shouldLiftToFront(fromLayer: 3))   // a pin's level
        XCTAssertFalse(CanvasController.shouldLiftToFront(fromLayer: -1))
    }

    func testOnlyASuccessfulLiftFromTheNormalLevelIsRecorded() {
        XCTAssertTrue(CanvasController.shouldRecordLift(fromLayer: 0, sent: true))
        XCTAssertFalse(CanvasController.shouldRecordLift(fromLayer: 0, sent: false))
        XCTAssertFalse(CanvasController.shouldRecordLift(fromLayer: 1, sent: true))
        XCTAssertFalse(CanvasController.shouldRecordLift(fromLayer: 2, sent: true))
        XCTAssertFalse(CanvasController.shouldRecordLift(fromLayer: 3, sent: true))
        XCTAssertFalse(CanvasController.shouldRecordLift(fromLayer: 1, sent: false))
    }

    // MARK: lowerLifted

    func testALiftedWindowStillAtTheFrontLevelIsPutBack() {
        XCTAssertTrue(CanvasController.shouldLowerLifted(recordedPID: 42, listedPID: 42,
                                                         listedLayer: Int(LiveWindowsWire.frontLevel)))
    }

    func testAWindowAtAnotherLevelIsNotPutBack() {
        // Already back at the normal level (by `lowerOnShow`, say), or owned by a lease or a pin since.
        XCTAssertFalse(CanvasController.shouldLowerLifted(recordedPID: 42, listedPID: 42, listedLayer: 0))
        XCTAssertFalse(CanvasController.shouldLowerLifted(recordedPID: 42, listedPID: 42,
                                                          listedLayer: Int(LiveWindowsWire.canvasLevel)))
        XCTAssertFalse(CanvasController.shouldLowerLifted(recordedPID: 42, listedPID: 42,
                                                          listedLayer: Int(LiveWindowsWire.pinnedLevel)))
    }

    func testAMissingOrReusedWindowIsNotPutBack() {
        XCTAssertFalse(CanvasController.shouldLowerLifted(recordedPID: 42, listedPID: nil, listedLayer: nil))
        XCTAssertFalse(CanvasController.shouldLowerLifted(recordedPID: 42, listedPID: 7,
                                                          listedLayer: Int(LiveWindowsWire.frontLevel)))
    }
}
