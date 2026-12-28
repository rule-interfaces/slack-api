public import JSON
public import JSON_Macros

extension Slack {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjsReaction: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var name: String
        public var users: [String]
        @Rest
        public var additional: [String: JSON]

        public init(count: Int64, name: String, users: [String], additional: [String: JSON] = [:]) {
            self.count = count
            self.name = name
            self.users = users
            self.additional = additional
        }
    }
}
