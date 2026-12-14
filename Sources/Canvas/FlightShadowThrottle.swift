import Foundation

/// How often the entered window's shadow look is sent to the add-on during a flight
/// (`CanvasController.throttledFlightShadow`): the shadow eases over the flight, and a request per
/// display tick is a socket round trip per tick for an easing nobody can see move that fast.
enum FlightShadowThrottle {
    /// The least time between two shadow updates sent mid-flight.
    static let interval: CFTimeInterval = 0.05

    /// Whether a shadow update is due. The first (nothing sent yet) and the settled last one
    /// (`progress` 1: the look the seam leaves the window with) always go; between them, at most
    /// one an `interval` apart.
    static func shouldSend(now: CFTimeInterval, lastSentAt: CFTimeInterval?, progress: Double) -> Bool {
        guard let lastSentAt else { return true }
        if progress >= 1 { return true }
        return now - lastSentAt >= interval
    }

    /// The shadow bytes to send this tick, or nil when the update is throttled: a non-due tick
    /// carries the frame only, so the driver makes no socket round trip for it.
    static func dataToSend(now: CFTimeInterval, lastSentAt: CFTimeInterval?, progress: Double, fresh: Data) -> Data? {
        shouldSend(now: now, lastSentAt: lastSentAt, progress: progress) ? fresh : nil
    }
}
