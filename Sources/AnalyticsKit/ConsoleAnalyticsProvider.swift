/// Prints every event to a sink (`print` by default) — useful during development, or as one
/// leg of a ``CompositeAnalyticsProvider`` alongside a real backend.
public struct ConsoleAnalyticsProvider: AnalyticsProvider {
    private let sink: @Sendable (String) -> Void

    public init(sink: @escaping @Sendable (String) -> Void = { print($0) }) {
        self.sink = sink
    }

    public func track(_ event: AnalyticsEvent) {
        sink("[Analytics] track \(event.name) \(event.parameters)")
    }

    public func identify(userID: String, traits: [String: String]) {
        sink("[Analytics] identify \(userID) \(traits)")
    }
}
