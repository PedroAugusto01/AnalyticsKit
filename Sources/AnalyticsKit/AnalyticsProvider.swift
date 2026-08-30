/// A single analytics backend (console logging, a vendor SDK, an internal collector...).
/// Conform to this to plug a new backend into ``AnalyticsTracker``.
public protocol AnalyticsProvider: Sendable {
    func track(_ event: AnalyticsEvent)
    func identify(userID: String, traits: [String: String])
}

public extension AnalyticsProvider {
    func identify(userID: String) {
        identify(userID: userID, traits: [:])
    }
}
