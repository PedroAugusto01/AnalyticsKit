/// Forwards every call to a fixed list of providers. Handy when a piece of code (e.g. a
/// third-party module) expects a single `AnalyticsProvider` but you want it to reach several
/// backends — ``AnalyticsTracker`` itself only needs this if you want that fan-out to look
/// like one provider from the outside.
public struct CompositeAnalyticsProvider: AnalyticsProvider {
    private let providers: [AnalyticsProvider]

    public init(_ providers: [AnalyticsProvider]) {
        self.providers = providers
    }

    public func track(_ event: AnalyticsEvent) {
        for provider in providers {
            provider.track(event)
        }
    }

    public func identify(userID: String, traits: [String: String]) {
        for provider in providers {
            provider.identify(userID: userID, traits: traits)
        }
    }
}
