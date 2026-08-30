import Foundation

/// Fans out `track`/`identify` calls to every registered ``AnalyticsProvider``, so the rest of
/// the app depends on one type instead of wiring each screen to every backend directly.
///
/// ```swift
/// let tracker = AnalyticsTracker(providers: [ConsoleAnalyticsProvider()])
/// tracker.track("screen_view", parameters: ["screen": "home"])
/// ```
public final class AnalyticsTracker: @unchecked Sendable {
    /// A default, process-wide tracker for apps that don't want to thread one through every
    /// initializer. Prefer an owned instance in tests.
    public static let shared = AnalyticsTracker()

    private var providers: [AnalyticsProvider]
    private let lock = NSLock()

    public init(providers: [AnalyticsProvider] = []) {
        self.providers = providers
    }

    public func add(_ provider: AnalyticsProvider) {
        lock.lock()
        providers.append(provider)
        lock.unlock()
    }

    public func track(_ event: AnalyticsEvent) {
        for provider in currentProviders() {
            provider.track(event)
        }
    }

    public func track(_ name: String, parameters: [String: String] = [:]) {
        track(AnalyticsEvent(name: name, parameters: parameters))
    }

    public func identify(userID: String, traits: [String: String] = [:]) {
        for provider in currentProviders() {
            provider.identify(userID: userID, traits: traits)
        }
    }

    private func currentProviders() -> [AnalyticsProvider] {
        lock.lock()
        defer { lock.unlock() }
        return providers
    }
}
