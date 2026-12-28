public import JSON
public import JSON_Macros

extension Slack {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjsEnterpriseUser: Hashable, Sendable, JSON.Coded {
        public var enterpriseId: String
        public var enterpriseName: String
        public var id: String
        public var isAdmin: Bool
        public var isOwner: Bool
        public var teams: [String]

        public init(enterpriseId: String, enterpriseName: String, id: String, isAdmin: Bool, isOwner: Bool, teams: [String]) {
            self.enterpriseId = enterpriseId
            self.enterpriseName = enterpriseName
            self.id = id
            self.isAdmin = isAdmin
            self.isOwner = isOwner
            self.teams = teams
        }
    }
}
