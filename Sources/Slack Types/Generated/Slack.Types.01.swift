public import JSON
public import JSON_Macros

extension Slack {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjsChannel: Hashable, Sendable, JSON.Coded {
        public var created: Int64
        public var creator: String
        public var id: String
        public var isChannel: Bool
        public var isMpim: Bool
        public var isOrgShared: Bool
        public var isPrivate: Bool
        public var isShared: Bool
        public var name: String
        public var nameNormalized: String
        public var purpose: Slack.ObjsChannel.Purpose
        public var topic: Slack.ObjsChannel.Topic
        public var acceptedUser: String?
        public var isArchived: Bool?
        public var isFrozen: Bool?
        public var isGeneral: Bool?
        public var isMember: Bool?
        public var isMoved: Int64?
        public var isNonThreadable: Bool?
        public var isPendingExtShared: Bool?
        public var isReadOnly: Bool?
        public var isThreadOnly: Bool?
        public var lastRead: String?
        public var latest: JSON?
        public var members: [String]?
        public var numMembers: Int64?
        public var pendingShared: [String]?
        public var previousNames: [String]?
        public var priority: Double?
        public var unlinked: Int64?
        public var unreadCount: Int64?
        public var unreadCountDisplay: Int64?

        public init(
            created: Int64,
            creator: String,
            id: String,
            isChannel: Bool,
            isMpim: Bool,
            isOrgShared: Bool,
            isPrivate: Bool,
            isShared: Bool,
            name: String,
            nameNormalized: String,
            purpose: Slack.ObjsChannel.Purpose,
            topic: Slack.ObjsChannel.Topic,
            acceptedUser: String? = nil,
            isArchived: Bool? = nil,
            isFrozen: Bool? = nil,
            isGeneral: Bool? = nil,
            isMember: Bool? = nil,
            isMoved: Int64? = nil,
            isNonThreadable: Bool? = nil,
            isPendingExtShared: Bool? = nil,
            isReadOnly: Bool? = nil,
            isThreadOnly: Bool? = nil,
            lastRead: String? = nil,
            latest: JSON? = nil,
            members: [String]? = nil,
            numMembers: Int64? = nil,
            pendingShared: [String]? = nil,
            previousNames: [String]? = nil,
            priority: Double? = nil,
            unlinked: Int64? = nil,
            unreadCount: Int64? = nil,
            unreadCountDisplay: Int64? = nil
        ) {
            self.created = created
            self.creator = creator
            self.id = id
            self.isChannel = isChannel
            self.isMpim = isMpim
            self.isOrgShared = isOrgShared
            self.isPrivate = isPrivate
            self.isShared = isShared
            self.name = name
            self.nameNormalized = nameNormalized
            self.purpose = purpose
            self.topic = topic
            self.acceptedUser = acceptedUser
            self.isArchived = isArchived
            self.isFrozen = isFrozen
            self.isGeneral = isGeneral
            self.isMember = isMember
            self.isMoved = isMoved
            self.isNonThreadable = isNonThreadable
            self.isPendingExtShared = isPendingExtShared
            self.isReadOnly = isReadOnly
            self.isThreadOnly = isThreadOnly
            self.lastRead = lastRead
            self.latest = latest
            self.members = members
            self.numMembers = numMembers
            self.pendingShared = pendingShared
            self.previousNames = previousNames
            self.priority = priority
            self.unlinked = unlinked
            self.unreadCount = unreadCount
            self.unreadCountDisplay = unreadCountDisplay
        }
    }
}

extension Slack.ObjsChannel {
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

extension Slack.ObjsChannel {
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
