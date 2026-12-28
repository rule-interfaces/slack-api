import Coder_Macros
public import JSON
public import JSON_Macros

extension Slack {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjsUser: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var isBot: Bool
        public var name: String
        public var profile: Slack.ObjsUserProfile
        public var updated: Double
        public var color: String?
        public var deleted: Bool?
        public var enterpriseUser: Slack.ObjsEnterpriseUser?
        @Named("has_2fa")
        public var has2Fa: Bool?
        public var isAdmin: Bool?
        public var isAppUser: Bool?
        public var isExternal: Bool?
        public var isForgotten: Bool?
        public var isInvitedUser: Bool?
        public var isOwner: Bool?
        public var isPrimaryOwner: Bool?
        public var isRestricted: Bool?
        public var isStranger: Bool?
        public var isUltraRestricted: Bool?
        public var locale: String?
        public var presence: String?
        public var realName: String?
        public var team: String?
        public var teamId: String?
        public var teamProfile: Slack.ObjsUser.TeamProfile?
        public var twoFactorType: String?
        public var tz: JSON?
        public var tzLabel: String?
        public var tzOffset: Double?
        public var teams: [String]?

        @inline(never)
        public init(
            id: String,
            isBot: Bool,
            name: String,
            profile: Slack.ObjsUserProfile,
            updated: Double,
            color: String? = nil,
            deleted: Bool? = nil,
            enterpriseUser: Slack.ObjsEnterpriseUser? = nil,
            has2Fa: Bool? = nil,
            isAdmin: Bool? = nil,
            isAppUser: Bool? = nil,
            isExternal: Bool? = nil,
            isForgotten: Bool? = nil,
            isInvitedUser: Bool? = nil,
            isOwner: Bool? = nil,
            isPrimaryOwner: Bool? = nil,
            isRestricted: Bool? = nil,
            isStranger: Bool? = nil,
            isUltraRestricted: Bool? = nil,
            locale: String? = nil,
            presence: String? = nil,
            realName: String? = nil,
            team: String? = nil,
            teamId: String? = nil,
            teamProfile: Slack.ObjsUser.TeamProfile? = nil,
            twoFactorType: String? = nil,
            tz: JSON? = nil,
            tzLabel: String? = nil,
            tzOffset: Double? = nil,
            teams: [String]? = nil
        ) {
            self.id = id
            self.isBot = isBot
            self.name = name
            self.profile = profile
            self.updated = updated
            self.color = color
            self.deleted = deleted
            self.enterpriseUser = enterpriseUser
            self.has2Fa = has2Fa
            self.isAdmin = isAdmin
            self.isAppUser = isAppUser
            self.isExternal = isExternal
            self.isForgotten = isForgotten
            self.isInvitedUser = isInvitedUser
            self.isOwner = isOwner
            self.isPrimaryOwner = isPrimaryOwner
            self.isRestricted = isRestricted
            self.isStranger = isStranger
            self.isUltraRestricted = isUltraRestricted
            self.locale = locale
            self.presence = presence
            self.realName = realName
            self.team = team
            self.teamId = teamId
            self.teamProfile = teamProfile
            self.twoFactorType = twoFactorType
            self.tz = tz
            self.tzLabel = tzLabel
            self.tzOffset = tzOffset
            self.teams = teams
        }
    }
}

extension Slack.ObjsUser {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamProfile: Hashable, Sendable, JSON.Coded {
        public var fields: [Slack.ObjsTeamProfileField]

        public init(fields: [Slack.ObjsTeamProfileField]) {
            self.fields = fields
        }
    }
}
