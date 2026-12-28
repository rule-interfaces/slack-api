public import JSON
public import JSON_Macros

extension Slack {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjsPaging: Hashable, Sendable, JSON.Coded {
        public var page: Int64
        public var total: Int64
        public var count: Int64?
        public var pages: Int64?
        public var perPage: Int64?
        public var spill: Int64?

        public init(page: Int64, total: Int64, count: Int64? = nil, pages: Int64? = nil, perPage: Int64? = nil, spill: Int64? = nil) {
            self.page = page
            self.total = total
            self.count = count
            self.pages = pages
            self.perPage = perPage
            self.spill = spill
        }
    }
}
