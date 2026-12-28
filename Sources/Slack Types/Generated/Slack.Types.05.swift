public import JSON
public import JSON_Macros

extension Slack {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjsConversation: Hashable, Sendable, JSON.Coded {
        public var created: Int64
        public var id: JSON
        public var isIm: Bool
        public var isOrgShared: Bool
        public var acceptedUser: String?
        public var connectedTeamIds: [JSON]?
        public var conversationHostId: String?
        public var creator: String?
        public var displayCounts: Slack.ObjsConversation.DisplayCounts?
        public var enterpriseId: String?
        public var hasPins: Bool?
        public var internalTeamIds: [String]?
        public var isArchived: Bool?
        public var isChannel: Bool?
        public var isExtShared: Bool?
        public var isFrozen: Bool?
        public var isGeneral: Bool?
        public var isGlobalShared: Bool?
        public var isGroup: Bool?
        public var isMember: Bool?
        public var isMoved: Int64?
        public var isMpim: Bool?
        public var isNonThreadable: Bool?
        public var isOpen: Bool?
        public var isOrgDefault: Bool?
        public var isOrgMandatory: Bool?
        public var isPendingExtShared: Bool?
        public var isPrivate: Bool?
        public var isReadOnly: Bool?
        public var isShared: Bool?
        public var isStarred: Bool?
        public var isThreadOnly: Bool?
        public var lastRead: String?
        public var latest: JSON?
        public var members: [String]?
        public var name: String?
        public var nameNormalized: String?
        public var numMembers: Int64?
        public var parentConversation: JSON?
        public var pendingConnectedTeamIds: [String]?
        public var pendingShared: [String]?
        public var pinCount: Int64?
        public var previousNames: [String]?
        public var priority: Double?
        public var purpose: Slack.ObjsConversation.Purpose?
        public var sharedTeamIds: [String]?
        public var shares: [Slack.ObjsConversation.Shares]?
        public var timezoneCount: Int64?
        public var topic: Slack.ObjsConversation.Topic?
        public var unlinked: Int64?
        public var unreadCount: Int64?
        public var unreadCountDisplay: Int64?
        public var useCase: String?
        public var user: String?
        public var version: Int64?
        public var isUserDeleted: Bool?

        @inline(never)
        public init(
            created: Int64,
            id: JSON,
            isIm: Bool,
            isOrgShared: Bool,
            acceptedUser: String? = nil,
            connectedTeamIds: [JSON]? = nil,
            conversationHostId: String? = nil,
            creator: String? = nil,
            displayCounts: Slack.ObjsConversation.DisplayCounts? = nil,
            enterpriseId: String? = nil,
            hasPins: Bool? = nil,
            internalTeamIds: [String]? = nil,
            isArchived: Bool? = nil,
            isChannel: Bool? = nil,
            isExtShared: Bool? = nil,
            isFrozen: Bool? = nil,
            isGeneral: Bool? = nil,
            isGlobalShared: Bool? = nil,
            isGroup: Bool? = nil,
            isMember: Bool? = nil,
            isMoved: Int64? = nil,
            isMpim: Bool? = nil,
            isNonThreadable: Bool? = nil,
            isOpen: Bool? = nil,
            isOrgDefault: Bool? = nil,
            isOrgMandatory: Bool? = nil,
            isPendingExtShared: Bool? = nil,
            isPrivate: Bool? = nil,
            isReadOnly: Bool? = nil,
            isShared: Bool? = nil,
            isStarred: Bool? = nil,
            isThreadOnly: Bool? = nil,
            lastRead: String? = nil,
            latest: JSON? = nil,
            members: [String]? = nil,
            name: String? = nil,
            nameNormalized: String? = nil,
            numMembers: Int64? = nil,
            parentConversation: JSON? = nil,
            pendingConnectedTeamIds: [String]? = nil,
            pendingShared: [String]? = nil,
            pinCount: Int64? = nil,
            previousNames: [String]? = nil,
            priority: Double? = nil,
            purpose: Slack.ObjsConversation.Purpose? = nil,
            sharedTeamIds: [String]? = nil,
            shares: [Slack.ObjsConversation.Shares]? = nil,
            timezoneCount: Int64? = nil,
            topic: Slack.ObjsConversation.Topic? = nil,
            unlinked: Int64? = nil,
            unreadCount: Int64? = nil,
            unreadCountDisplay: Int64? = nil,
            useCase: String? = nil,
            user: String? = nil,
            version: Int64? = nil,
            isUserDeleted: Bool? = nil
        ) {
            self.created = created
            self.id = id
            self.isIm = isIm
            self.isOrgShared = isOrgShared
            self.acceptedUser = acceptedUser
            self.connectedTeamIds = connectedTeamIds
            self.conversationHostId = conversationHostId
            self.creator = creator
            self.displayCounts = displayCounts
            self.enterpriseId = enterpriseId
            self.hasPins = hasPins
            self.internalTeamIds = internalTeamIds
            self.isArchived = isArchived
            self.isChannel = isChannel
            self.isExtShared = isExtShared
            self.isFrozen = isFrozen
            self.isGeneral = isGeneral
            self.isGlobalShared = isGlobalShared
            self.isGroup = isGroup
            self.isMember = isMember
            self.isMoved = isMoved
            self.isMpim = isMpim
            self.isNonThreadable = isNonThreadable
            self.isOpen = isOpen
            self.isOrgDefault = isOrgDefault
            self.isOrgMandatory = isOrgMandatory
            self.isPendingExtShared = isPendingExtShared
            self.isPrivate = isPrivate
            self.isReadOnly = isReadOnly
            self.isShared = isShared
            self.isStarred = isStarred
            self.isThreadOnly = isThreadOnly
            self.lastRead = lastRead
            self.latest = latest
            self.members = members
            self.name = name
            self.nameNormalized = nameNormalized
            self.numMembers = numMembers
            self.parentConversation = parentConversation
            self.pendingConnectedTeamIds = pendingConnectedTeamIds
            self.pendingShared = pendingShared
            self.pinCount = pinCount
            self.previousNames = previousNames
            self.priority = priority
            self.purpose = purpose
            self.sharedTeamIds = sharedTeamIds
            self.shares = shares
            self.timezoneCount = timezoneCount
            self.topic = topic
            self.unlinked = unlinked
            self.unreadCount = unreadCount
            self.unreadCountDisplay = unreadCountDisplay
            self.useCase = useCase
            self.user = user
            self.version = version
            self.isUserDeleted = isUserDeleted
        }
    }
}

extension Slack.ObjsConversation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DisplayCounts: Hashable, Sendable, JSON.Coded {
        public var displayCounts: Int64
        public var guestCounts: Int64

        public init(displayCounts: Int64, guestCounts: Int64) {
            self.displayCounts = displayCounts
            self.guestCounts = guestCounts
        }
    }
}

extension Slack.ObjsConversation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Purpose: Hashable, Sendable, JSON.Coded {
        public var creator: String
        public var lastSet: Int64
        public var value: String

        public init(creator: String, lastSet: Int64, value: String) {
            self.creator = creator
            self.lastSet = lastSet
            self.value = value
        }
    }
}

extension Slack.ObjsConversation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Shares: Hashable, Sendable, JSON.Coded {
        public var isActive: Bool
        public var team: Slack.ObjsTeam
        public var acceptedUser: String?
        public var user: String?
        public var dateCreate: Int64?
        public var id: String?
        public var name: String?

        @inline(never)
        public init(isActive: Bool, team: Slack.ObjsTeam, acceptedUser: String? = nil, user: String? = nil, dateCreate: Int64? = nil, id: String? = nil, name: String? = nil) {
            self.isActive = isActive
            self.team = team
            self.acceptedUser = acceptedUser
            self.user = user
            self.dateCreate = dateCreate
            self.id = id
            self.name = name
        }
    }
}

extension Slack.ObjsConversation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Topic: Hashable, Sendable, JSON.Coded {
        public var creator: String
        public var lastSet: Int64
        public var value: String

        public init(creator: String, lastSet: Int64, value: String) {
            self.creator = creator
            self.lastSet = lastSet
            self.value = value
        }
    }
}
