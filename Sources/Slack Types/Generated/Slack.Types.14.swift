public import JSON
public import JSON_Macros

extension Slack {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjsSubteam: Hashable, Sendable, JSON.Coded {
        public var autoType: JSON
        public var createdBy: String
        public var dateCreate: Int64
        public var dateDelete: Int64
        public var dateUpdate: Int64
        public var deletedBy: JSON
        public var description: String
        public var handle: String
        public var id: String
        public var isExternal: Bool
        public var isUsergroup: Bool
        public var name: String
        public var prefs: Slack.ObjsSubteam.Prefs
        public var teamId: String
        public var updatedBy: String
        public var autoProvision: Bool?
        public var channelCount: Int64?
        public var enterpriseSubteamId: String?
        public var isSubteam: Bool?
        public var userCount: JSON?
        public var users: [String]?

        public init(
            autoType: JSON,
            createdBy: String,
            dateCreate: Int64,
            dateDelete: Int64,
            dateUpdate: Int64,
            deletedBy: JSON,
            description: String,
            handle: String,
            id: String,
            isExternal: Bool,
            isUsergroup: Bool,
            name: String,
            prefs: Slack.ObjsSubteam.Prefs,
            teamId: String,
            updatedBy: String,
            autoProvision: Bool? = nil,
            channelCount: Int64? = nil,
            enterpriseSubteamId: String? = nil,
            isSubteam: Bool? = nil,
            userCount: JSON? = nil,
            users: [String]? = nil
        ) {
            self.autoType = autoType
            self.createdBy = createdBy
            self.dateCreate = dateCreate
            self.dateDelete = dateDelete
            self.dateUpdate = dateUpdate
            self.deletedBy = deletedBy
            self.description = description
            self.handle = handle
            self.id = id
            self.isExternal = isExternal
            self.isUsergroup = isUsergroup
            self.name = name
            self.prefs = prefs
            self.teamId = teamId
            self.updatedBy = updatedBy
            self.autoProvision = autoProvision
            self.channelCount = channelCount
            self.enterpriseSubteamId = enterpriseSubteamId
            self.isSubteam = isSubteam
            self.userCount = userCount
            self.users = users
        }
    }
}

extension Slack.ObjsSubteam {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Prefs: Hashable, Sendable, JSON.Coded {
        public var channels: [String]
        public var groups: [String]

        public init(channels: [String], groups: [String]) {
            self.channels = channels
            self.groups = groups
        }
    }
}
