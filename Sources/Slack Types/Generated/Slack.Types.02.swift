public import JSON
public import JSON_Macros

extension Slack {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjsResources: Hashable, Sendable, JSON.Coded {
        public var ids: [String]
        public var excludedIds: [String]?
        public var wildcard: Bool?

        public init(ids: [String], excludedIds: [String]? = nil, wildcard: Bool? = nil) {
            self.ids = ids
            self.excludedIds = excludedIds
            self.wildcard = wildcard
        }
    }
}
