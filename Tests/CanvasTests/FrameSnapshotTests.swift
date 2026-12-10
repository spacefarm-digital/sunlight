import XCTest
@testable import Canvas

/// A native frame means something on the canvas only through the camera it was read with.
final class FrameSnapshotTests: XCTestCase {
    private func info(_ id: CGWindowID, _ bounds: CGRect) -> WindowInfo {
        WindowInfo(id: id, pid: 1, layer: 0, bounds: bounds, title: nil, alpha: 1)
    }

    func testAFrameIsSeenThroughTheSnapshotsCamera() {
        let camera = Camera(origin: CGPoint(x: 1000, y: 500), zoom: 1)
        let snapshot = FrameSnapshot(list: [info(7, CGRect(x: 40, y: 60, width: 300, height: 200))], camera: camera)
        XCTAssertEqual(snapshot.worldOrigin(of: 7), CGPoint(x: 1040, y: 560))
        XCTAssertEqual(snapshot[7], CGRect(x: 40, y: 60, width: 300, height: 200))
        XCTAssertTrue(snapshot.has(7))
    }

    func testZoomedOutTheSizeIsStillTheRealSize() {
        // World units are points at 1:1: only the origin goes through the camera.
        let camera = Camera(origin: .zero, zoom: 0.5)
        let snapshot = FrameSnapshot(list: [info(7, CGRect(x: 100, y: 100, width: 300, height: 200))], camera: camera)
        XCTAssertEqual(snapshot.worldOrigin(of: 7), CGPoint(x: 200, y: 200))
    }

    func testAWindowNotOnScreenHasNoPlace() {
        let snapshot = FrameSnapshot(list: [], camera: Camera())
        XCTAssertNil(snapshot[7])
        XCTAssertNil(snapshot.worldOrigin(of: 7))
        XCTAssertFalse(snapshot.has(7))
    }

    func testAnEmptyFrameIsNowhere() {
        // The Dock mid-restart lists every window with no size; read as frames they'd all land at the camera's origin.
        let snapshot = FrameSnapshot(list: [info(7, CGRect(x: 0, y: 0, width: 0, height: 0))], camera: Camera(origin: CGPoint(x: 9, y: 9), zoom: 1))
        XCTAssertTrue(snapshot.has(7), "it is on screen")
        XCTAssertNil(snapshot.worldOrigin(of: 7), "but it has no place")
        XCTAssertFalse(FrameSnapshot.hasSize(CGRect(x: 1, y: 1, width: 0.5, height: 30)))
        XCTAssertTrue(FrameSnapshot.hasSize(CGRect(x: 1, y: 1, width: 1, height: 1)))
    }

    func testAListingReadAtOneCameraAppliedAfterTheCameraMovesDoesNotDrift() {
        // The listing and its camera are read together (`runDiff` captures the camera before the hop
        // to the listing queue); applied afterwards, through that camera, a frame lands where it was
        // read. Read through the camera by then — already moved — it lands somewhere it never was.
        let list = [info(7, CGRect(x: 100, y: 100, width: 300, height: 200))]
        let readAt = Camera(origin: CGPoint(x: 1000, y: 500), zoom: 1)
        let movedTo = Camera(origin: CGPoint(x: 2000, y: 1500), zoom: 0.5)
        let paired = FrameSnapshot(list: list, camera: readAt)
        XCTAssertEqual(paired.worldOrigin(of: 7), CGPoint(x: 1100, y: 600))
        let drifted = FrameSnapshot(list: list, camera: movedTo)
        XCTAssertNotEqual(drifted.worldOrigin(of: 7), paired.worldOrigin(of: 7))
    }

    func testTheFrontEntryWinsADuplicate() {
        let snapshot = FrameSnapshot(list: [info(7, CGRect(x: 1, y: 1, width: 10, height: 10)), info(7, CGRect(x: 2, y: 2, width: 10, height: 10))], camera: Camera())
        XCTAssertEqual(snapshot[7]?.origin, CGPoint(x: 1, y: 1))
    }
}
