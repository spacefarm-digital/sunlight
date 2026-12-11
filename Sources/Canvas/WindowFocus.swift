import CoreGraphics

/// Accessibility can report A → B → A before the first window ID comes back.
/// Even a return to the window already entered supersedes the earlier read.
struct WindowFocus {
    private(set) var revision: UInt64 = 0

    @discardableResult
    mutating func advance() -> UInt64 {
        revision &+= 1
        return revision
    }

    func shouldEnter(_ window: CGWindowID, current: CGWindowID?, read: UInt64) -> Bool {
        read == revision && current != nil && current != window
    }
}
