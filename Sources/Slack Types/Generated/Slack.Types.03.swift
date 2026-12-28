public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Slack {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjsMessage: Hashable, Sendable, JSON.Coded {
        public var text: String
        public var ts: String
        public var attachments: [Slack.ObjsMessage.Attachments]?
        public var blocks: [Slack.ObjsMessage.Blocks]?
        public var botId: JSON?
        public var botProfile: Slack.ObjsBotProfile?
        public var clientMsgId: String?
        public var comment: Slack.ObjsComment?
        public var displayAsBot: Bool?
        public var file: Slack.ObjsFile?
        public var files: [Slack.ObjsFile]?
        public var icons: Slack.ObjsMessage.Icons?
        public var inviter: String?
        public var isDelayedMessage: Bool?
        public var isIntro: Bool?
        public var isStarred: Bool?
        public var lastRead: String?
        public var latestReply: String?
        public var name: String?
        public var oldName: String?
        public var parentUserId: String?
        public var permalink: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var pinnedTo: [String]?
        public var purpose: String?
        public var reactions: [Slack.ObjsReaction]?
        public var replyCount: Int64?
        public var replyUsers: [String]?
        public var replyUsersCount: Int64?
        public var sourceTeam: String?
        public var subscribed: Bool?
        public var subtype: String?
        public var team: String?
        public var threadTs: String?
        public var topic: String?
        public var type: String?
        public var unreadCount: Int64?
        public var upload: Bool?
        public var user: String?
        public var userProfile: Slack.ObjsUserProfileShort?
        public var userTeam: String?
        public var username: String?

        @inline(never)
        public init(
            text: String,
            ts: String,
            attachments: [Slack.ObjsMessage.Attachments]? = nil,
            blocks: [Slack.ObjsMessage.Blocks]? = nil,
            botId: JSON? = nil,
            botProfile: Slack.ObjsBotProfile? = nil,
            clientMsgId: String? = nil,
            comment: Slack.ObjsComment? = nil,
            displayAsBot: Bool? = nil,
            file: Slack.ObjsFile? = nil,
            files: [Slack.ObjsFile]? = nil,
            icons: Slack.ObjsMessage.Icons? = nil,
            inviter: String? = nil,
            isDelayedMessage: Bool? = nil,
            isIntro: Bool? = nil,
            isStarred: Bool? = nil,
            lastRead: String? = nil,
            latestReply: String? = nil,
            name: String? = nil,
            oldName: String? = nil,
            parentUserId: String? = nil,
            permalink: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            pinnedTo: [String]? = nil,
            purpose: String? = nil,
            reactions: [Slack.ObjsReaction]? = nil,
            replyCount: Int64? = nil,
            replyUsers: [String]? = nil,
            replyUsersCount: Int64? = nil,
            sourceTeam: String? = nil,
            subscribed: Bool? = nil,
            subtype: String? = nil,
            team: String? = nil,
            threadTs: String? = nil,
            topic: String? = nil,
            type: String? = nil,
            unreadCount: Int64? = nil,
            upload: Bool? = nil,
            user: String? = nil,
            userProfile: Slack.ObjsUserProfileShort? = nil,
            userTeam: String? = nil,
            username: String? = nil
        ) {
            self.text = text
            self.ts = ts
            self.attachments = attachments
            self.blocks = blocks
            self.botId = botId
            self.botProfile = botProfile
            self.clientMsgId = clientMsgId
            self.comment = comment
            self.displayAsBot = displayAsBot
            self.file = file
            self.files = files
            self.icons = icons
            self.inviter = inviter
            self.isDelayedMessage = isDelayedMessage
            self.isIntro = isIntro
            self.isStarred = isStarred
            self.lastRead = lastRead
            self.latestReply = latestReply
            self.name = name
            self.oldName = oldName
            self.parentUserId = parentUserId
            self.permalink = permalink
            self.pinnedTo = pinnedTo
            self.purpose = purpose
            self.reactions = reactions
            self.replyCount = replyCount
            self.replyUsers = replyUsers
            self.replyUsersCount = replyUsersCount
            self.sourceTeam = sourceTeam
            self.subscribed = subscribed
            self.subtype = subtype
            self.team = team
            self.threadTs = threadTs
            self.topic = topic
            self.type = type
            self.unreadCount = unreadCount
            self.upload = upload
            self.user = user
            self.userProfile = userProfile
            self.userTeam = userTeam
            self.username = username
        }
    }
}

extension Slack.ObjsMessage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Attachments: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var fallback: String?
        public var imageBytes: Int64?
        public var imageHeight: Int64?
        public var imageUrl: String?
        public var imageWidth: Int64?

        public init(id: Int64, fallback: String? = nil, imageBytes: Int64? = nil, imageHeight: Int64? = nil, imageUrl: String? = nil, imageWidth: Int64? = nil) {
            self.id = id
            self.fallback = fallback
            self.imageBytes = imageBytes
            self.imageHeight = imageHeight
            self.imageUrl = imageUrl
            self.imageWidth = imageWidth
        }
    }
}

extension Slack.ObjsMessage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Blocks: Hashable, Sendable, JSON.Coded {
        public var type: String
        @Rest
        public var additional: [String: JSON]

        public init(type: String, additional: [String: JSON] = [:]) {
            self.type = type
            self.additional = additional
        }
    }
}

extension Slack.ObjsMessage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Icons: Hashable, Sendable, JSON.Coded {
        public var emoji: String?
        @Named("image_64")
        public var image64: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(emoji: String? = nil, image64: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.emoji = emoji
            self.image64 = image64
        }
    }
}
