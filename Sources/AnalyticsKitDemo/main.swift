import AnalyticsKit

let tracker = AnalyticsTracker(providers: [ConsoleAnalyticsProvider()])

tracker.identify(userID: "user-123", traits: ["plan": "pro"])
tracker.track("screen_view", parameters: ["screen": "home"])
tracker.track("button_tap", parameters: ["button": "checkout"])
