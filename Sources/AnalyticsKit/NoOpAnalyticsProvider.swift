/// Discards every event. Useful as a default/placeholder provider — in SwiftUI previews, or
/// before a real backend is configured — so call sites never need to check for `nil`.
public struct NoOpAnalyticsProvider: AnalyticsProvider {
    public init() {}
    public func track(_ event: AnalyticsEvent) {}
    public func identify(userID: String, traits: [String: String]) {}
}
