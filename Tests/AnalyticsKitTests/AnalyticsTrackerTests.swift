import XCTest
@testable import AnalyticsKit

private final class RecordingProvider: AnalyticsProvider, @unchecked Sendable {
    private(set) var trackedEvents: [AnalyticsEvent] = []
    private(set) var identifiedUsers: [(userID: String, traits: [String: String])] = []

    func track(_ event: AnalyticsEvent) {
        trackedEvents.append(event)
    }

    func identify(userID: String, traits: [String: String]) {
        identifiedUsers.append((userID, traits))
    }
}

final class AnalyticsTrackerTests: XCTestCase {
    func testTrackForwardsToEveryProvider() {
        let first = RecordingProvider()
        let second = RecordingProvider()
        let tracker = AnalyticsTracker(providers: [first, second])

        tracker.track("button_tap", parameters: ["button": "checkout"])

        XCTAssertEqual(first.trackedEvents, [AnalyticsEvent(name: "button_tap", parameters: ["button": "checkout"])])
        XCTAssertEqual(second.trackedEvents, first.trackedEvents)
    }

    func testIdentifyForwardsToEveryProvider() {
        let provider = RecordingProvider()
        let tracker = AnalyticsTracker(providers: [provider])

        tracker.identify(userID: "user-1", traits: ["plan": "pro"])

        XCTAssertEqual(provider.identifiedUsers.count, 1)
        XCTAssertEqual(provider.identifiedUsers.first?.userID, "user-1")
        XCTAssertEqual(provider.identifiedUsers.first?.traits, ["plan": "pro"])
    }

    func testAddAppendsAProviderAfterInit() {
        let provider = RecordingProvider()
        let tracker = AnalyticsTracker()

        tracker.add(provider)
        tracker.track("event")

        XCTAssertEqual(provider.trackedEvents.map(\.name), ["event"])
    }
}
