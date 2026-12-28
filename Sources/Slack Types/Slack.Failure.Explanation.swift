public import JSON
public import JSON_Macros

extension Slack.Failure {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Explanation: JSON.Coded, Hashable, Sendable {
        public var ok: Bool?
        public var error: String?

        public init(ok: Bool? = nil, error: String? = nil) {
            self.ok = ok
            self.error = error
        }
    }
}
