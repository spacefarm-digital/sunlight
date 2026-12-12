import CoreGraphics

/// Accessibility can report A → B → A before the first window ID comes back.
/// Even a return to the window already entered supersedes the earlier read.
struct WindowFocus {
    private(set) var revision: UInt64 = 0
    private(set) var pendingPID: pid_t = 0

    /// A first window is still pending while its preview is being created. A retry or
    /// another focus notification must supersede the outstanding read, even in the same app.
    @discardableResult
    mutating func wait(for pid: pid_t) -> UInt64 {
        pendingPID = pid
        return advance()
    }

    mutating func clearWait() {
        guard pendingPID != 0 else { return }
        pendingPID = 0
        advance()
    }

    func isWaiting(for pid: pid_t, read: UInt64) -> Bool {
        pendingPID == pid && read == revision
    }

    @discardableResult
    mutating func advance() -> UInt64 {
        revision &+= 1
        return revision
    }

    func shouldEnter(_ window: CGWindowID, current: CGWindowID?, read: UInt64) -> Bool {
        read == revision && current != nil && current != window
    }
}
