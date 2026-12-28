public import JSON
public import JSON_Macros

extension Slack {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjsPrimaryOwner: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var id: String

        public init(email: String, id: String) {
            self.email = email
            self.id = id
        }
    }
}
