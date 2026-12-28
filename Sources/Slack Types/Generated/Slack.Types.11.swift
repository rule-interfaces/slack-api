public import JSON
public import JSON_Macros

extension Slack {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjsReminder: Hashable, Sendable, JSON.Coded {
        public var creator: String
        public var id: String
        public var recurring: Bool
        public var text: String
        public var user: String
        public var completeTs: Int64?
        public var time: Int64?

        public init(creator: String, id: String, recurring: Bool, text: String, user: String, completeTs: Int64? = nil, time: Int64? = nil) {
            self.creator = creator
            self.id = id
            self.recurring = recurring
            self.text = text
            self.user = user
            self.completeTs = completeTs
            self.time = time
        }
    }
}
