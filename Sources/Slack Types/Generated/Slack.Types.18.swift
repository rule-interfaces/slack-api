public import JSON
public import JSON_Macros

extension Slack {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjsExternalOrgMigrations: Hashable, Sendable, JSON.Coded {
        public var current: [Slack.ObjsExternalOrgMigrations.Current]
        public var dateUpdated: Int64

        public init(current: [Slack.ObjsExternalOrgMigrations.Current], dateUpdated: Int64) {
            self.current = current
            self.dateUpdated = dateUpdated
        }
    }
}

extension Slack.ObjsExternalOrgMigrations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Current: Hashable, Sendable, JSON.Coded {
        public var dateStarted: Int64
        public var teamId: String

        public init(dateStarted: Int64, teamId: String) {
            self.dateStarted = dateStarted
            self.teamId = teamId
        }
    }
}
