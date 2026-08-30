import XCTest
import AnalyticsKit
@testable import AnalyticsKitMock

final class SpyAnalyticsProviderTests: XCTestCase {
    func testRecordsTrackedEvents() {
        let spy = SpyAnalyticsProvider()

        spy.track(AnalyticsEvent(name: "screen_view", parameters: ["screen": "home"]))
        spy.track(AnalyticsEvent(name: "button_tap"))

        XCTAssertEqual(spy.trackedEvents.map(\.name), ["screen_view", "button_tap"])
    }

    func testRecordsIdentifiedUsers() {
        let spy = SpyAnalyticsProvider()

        spy.identify(userID: "user-1", traits: ["plan": "pro"])

        XCTAssertEqual(spy.identifiedUsers.count, 1)
        XCTAssertEqual(spy.identifiedUsers.first?.userID, "user-1")
        XCTAssertEqual(spy.identifiedUsers.first?.traits, ["plan": "pro"])
    }
}
