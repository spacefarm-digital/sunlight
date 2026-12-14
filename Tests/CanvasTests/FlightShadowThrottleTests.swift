import XCTest
@testable import Canvas

final class FlightShadowThrottleTests: XCTestCase {
    func testTheFirstUpdateAlwaysSends() {
        XCTAssertTrue(FlightShadowThrottle.shouldSend(now: 10, lastSentAt: nil, progress: 0))
    }

    func testMidFlightUpdatesAreHeldUntilTheInterval() {
        let last = 10.0
        XCTAssertFalse(FlightShadowThrottle.shouldSend(now: last + 0.016, lastSentAt: last, progress: 0.5))
        XCTAssertFalse(FlightShadowThrottle.shouldSend(now: last + 0.049, lastSentAt: last, progress: 0.5))
        XCTAssertTrue(FlightShadowThrottle.shouldSend(now: last + 0.05, lastSentAt: last, progress: 0.5))
        XCTAssertTrue(FlightShadowThrottle.shouldSend(now: last + 0.2, lastSentAt: last, progress: 0.5))
    }

    func testTheSettledLastUpdateAlwaysSends() {
        // Even a tick after the previous one: the seam must leave the window with the final look.
        XCTAssertTrue(FlightShadowThrottle.shouldSend(now: 10.016, lastSentAt: 10, progress: 1))
    }

    func testThrottledTickCarriesNoShadowData() {
        let fresh = Data([0x74, 0x01])
        let last = 10.0
        XCTAssertNil(FlightShadowThrottle.dataToSend(now: last + 0.016, lastSentAt: last, progress: 0.5, fresh: fresh))
        XCTAssertNil(FlightShadowThrottle.dataToSend(now: last + 0.049, lastSentAt: last, progress: 0.5, fresh: fresh))
    }

    func testDueTicksCarryTheFreshShadowData() {
        let fresh = Data([0x74, 0x01])
        let last = 10.0
        XCTAssertEqual(FlightShadowThrottle.dataToSend(now: last, lastSentAt: nil, progress: 0, fresh: fresh), fresh)
        XCTAssertEqual(FlightShadowThrottle.dataToSend(now: last + 0.05, lastSentAt: last, progress: 0.5, fresh: fresh), fresh)
        XCTAssertEqual(FlightShadowThrottle.dataToSend(now: last + 0.016, lastSentAt: last, progress: 1, fresh: fresh), fresh)
    }
}
