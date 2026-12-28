public import JSON
public import JSON_Macros

extension Slack {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjsResponseMetadata: Hashable, Sendable, JSON.Coded {
        public var nextCursor: String?
        public var messages: [String]?
        public var warnings: [String]?

        public init(nextCursor: String? = nil, messages: [String]? = nil, warnings: [String]? = nil) {
            self.nextCursor = nextCursor
            self.messages = messages
            self.warnings = warnings
        }
    }
}
