import AppKit
import XCTest
@testable import Canvas

final class SettingsTests: XCTestCase {
    func testCommandLineCanDisableLayoutPersistenceWithoutChangingSavedPreferences() async {
        await MainActor.run {
            let defaults = UserDefaults.standard
            let original = defaults.volatileDomain(forName: UserDefaults.argumentDomain)
            defer { defaults.setVolatileDomain(original, forName: UserDefaults.argumentDomain) }
            var arguments = original
            // NSArgumentDomain contains strings for flags passed to a development/test launch.
            arguments["CanvasRemember"] = "NO"
            defaults.setVolatileDomain(arguments, forName: UserDefaults.argumentDomain)
            XCTAssertFalse(Settings.rememberCanvas)
            arguments["CanvasRemember"] = "YES"
            defaults.setVolatileDomain(arguments, forName: UserDefaults.argumentDomain)
            XCTAssertTrue(Settings.rememberCanvas)
        }
    }

    func testSwitcherEdgeDefaultsToBottomAndRoundTrips() async {
        await MainActor.run {
            let defaults = UserDefaults.standard
            let saved = defaults.object(forKey: "SwitcherEdge")
            defer { defaults.set(saved, forKey: "SwitcherEdge") }
            defaults.removeObject(forKey: "SwitcherEdge")
            XCTAssertEqual(Settings.switcherEdge, .bottom)
            for edge in SwitcherEdge.allCases {
                Settings.switcherEdge = edge
                XCTAssertEqual(Settings.switcherEdge, edge)
            }
            defaults.set("diagonal", forKey: "SwitcherEdge")
            XCTAssertEqual(Settings.switcherEdge, .bottom)
        }
    }

    func testClickAndSnapPreferencesDefaultAndRoundTrip() async {
        await MainActor.run {
            let defaults = UserDefaults.standard
            let keys = ["singleClickBehavior", "windowSnapStrength"]
            let saved = keys.map { defaults.object(forKey: $0) }
            defer {
                for (key, value) in zip(keys, saved) {
                    if let value { defaults.set(value, forKey: key) }
                    else { defaults.removeObject(forKey: key) }
                }
            }
            keys.forEach { defaults.removeObject(forKey: $0) }
            XCTAssertEqual(Settings.singleClickBehavior, .centerWindow)
            XCTAssertEqual(Settings.windowSnapStrength, .strong)

            for behavior in Settings.SingleClickBehavior.allCases {
                Settings.singleClickBehavior = behavior
                XCTAssertEqual(defaults.string(forKey: "singleClickBehavior"), behavior.rawValue)
                XCTAssertEqual(Settings.singleClickBehavior, behavior)
            }
            for strength in Settings.WindowSnapStrength.allCases {
                Settings.windowSnapStrength = strength
                XCTAssertEqual(defaults.string(forKey: "windowSnapStrength"), strength.rawValue)
                XCTAssertEqual(Settings.windowSnapStrength, strength)
            }
            defaults.set("invalid", forKey: "singleClickBehavior")
            defaults.set("invalid", forKey: "windowSnapStrength")
            XCTAssertEqual(Settings.singleClickBehavior, .centerWindow)
            XCTAssertEqual(Settings.windowSnapStrength, .strong)
        }
    }

    /// The Settings window's pictures run only while some of it can be seen: hidden with the app, closed
    /// or wholly covered, they hold (`SettingsWindowController.isOnScreen`).
    func testSettingsIsOnScreenOnlyWhenOrderedInAndNotHidden() {
        XCTAssertTrue(SettingsWindowController.isOnScreen(visible: true, occlusion: [.visible]))
        XCTAssertFalse(SettingsWindowController.isOnScreen(visible: true, occlusion: []))
        XCTAssertFalse(SettingsWindowController.isOnScreen(visible: false, occlusion: [.visible]))
        XCTAssertFalse(SettingsWindowController.isOnScreen(visible: false, occlusion: []))
    }
}
