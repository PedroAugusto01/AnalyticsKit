import Foundation
import AnalyticsKit

/// Test double that records every `track`/`identify` call it receives, so tests can assert on
/// what was sent without a real backend.
///
/// ```swift
/// let spy = SpyAnalyticsProvider()
/// let tracker = AnalyticsTracker(providers: [spy])
///
/// tracker.track("button_tap")
///
/// XCTAssertEqual(spy.trackedEvents.map(\.name), ["button_tap"])
/// ```
public final class SpyAnalyticsProvider: AnalyticsProvider, @unchecked Sendable {
    public private(set) var trackedEvents: [AnalyticsEvent] = []
    public private(set) var identifiedUsers: [(userID: String, traits: [String: String])] = []

    private let lock = NSLock()

    public init() {}

    public func track(_ event: AnalyticsEvent) {
        lock.lock()
        trackedEvents.append(event)
        lock.unlock()
    }

    public func identify(userID: String, traits: [String: String]) {
        lock.lock()
        identifiedUsers.append((userID, traits))
        lock.unlock()
    }
}
