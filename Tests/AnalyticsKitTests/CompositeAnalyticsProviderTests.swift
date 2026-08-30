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

final class CompositeAnalyticsProviderTests: XCTestCase {
    func testTrackForwardsToEveryWrappedProvider() {
        let first = RecordingProvider()
        let second = RecordingProvider()
        let composite = CompositeAnalyticsProvider([first, second])

        composite.track(AnalyticsEvent(name: "event"))

        XCTAssertEqual(first.trackedEvents.map(\.name), ["event"])
        XCTAssertEqual(second.trackedEvents.map(\.name), ["event"])
    }

    func testIdentifyForwardsToEveryWrappedProvider() {
        let first = RecordingProvider()
        let second = RecordingProvider()
        let composite = CompositeAnalyticsProvider([first, second])

        composite.identify(userID: "user-1")

        XCTAssertEqual(first.identifiedUsers.first?.userID, "user-1")
        XCTAssertEqual(second.identifiedUsers.first?.userID, "user-1")
    }
}
