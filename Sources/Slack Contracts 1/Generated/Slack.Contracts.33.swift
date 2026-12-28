public import Coder
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Slack_Types

extension SlackContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Chat: Chat.Interface, Sendable {
        public protocol Interface {
            var scheduledMessages: SlackContracts1.Chat.ScheduledMessages { get }
            func delete(_ request: SlackContracts1.Chat.Request.Delete) async throws(Slack.Failure) -> SlackContracts1.Chat.Reply.Delete
            func deleteScheduledMessage(_ request: SlackContracts1.Chat.Request.DeleteScheduledMessage) async throws(Slack.Failure) -> SlackContracts1.Chat.Reply.DeleteScheduledMessage
            func getPermalink(_ query: SlackContracts1.Chat.Request.GetPermalinkQuery) async throws(Slack.Failure) -> SlackContracts1.Chat.Reply.GetPermalink
            func meMessage(_ request: SlackContracts1.Chat.Request.MeMessage) async throws(Slack.Failure) -> SlackContracts1.Chat.Reply.MeMessage
            func postEphemeral(_ request: SlackContracts1.Chat.Request.PostEphemeral) async throws(Slack.Failure) -> SlackContracts1.Chat.Reply.PostEphemeral
            func postMessage(_ request: SlackContracts1.Chat.Request.PostMessage) async throws(Slack.Failure) -> SlackContracts1.Chat.Reply.PostMessage
            func scheduleMessage(_ request: SlackContracts1.Chat.Request.ScheduleMessage) async throws(Slack.Failure) -> SlackContracts1.Chat.Reply.ScheduleMessage
            func unfurl(_ request: SlackContracts1.Chat.Request.Unfurl) async throws(Slack.Failure) -> SlackContracts1.Chat.Reply.Unfurl
            func update(_ request: SlackContracts1.Chat.Request.Update) async throws(Slack.Failure) -> SlackContracts1.Chat.Reply.Update
        }
    }
}

extension SlackContracts1.Chat: HTTP.Interface {}

extension SlackContracts1.Chat.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/chat.delete"
        HTTP.Body.form(SlackContracts1.Chat.Request.Delete.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts1.Chat.Reply.Delete.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts1.Chat.Reply.Delete.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts1.Chat.DeleteScheduledMessage: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/chat.deleteScheduledMessage"
        HTTP.Body.form(SlackContracts1.Chat.Request.DeleteScheduledMessage.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts1.Chat.Reply.DeleteScheduledMessage.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts1.Chat.Reply.DeleteScheduledMessage.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts1.Chat.GetPermalink: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/chat.getPermalink"
        HTTP.Query.form(SlackContracts1.Chat.Request.GetPermalinkQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts1.Chat.Reply.GetPermalink.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts1.Chat.Reply.GetPermalink.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts1.Chat.MeMessage: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/chat.meMessage"
        HTTP.Body.form(SlackContracts1.Chat.Request.MeMessage.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts1.Chat.Reply.MeMessage.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts1.Chat.Reply.MeMessage.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts1.Chat.PostEphemeral: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/chat.postEphemeral"
        HTTP.Body.form(SlackContracts1.Chat.Request.PostEphemeral.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts1.Chat.Reply.PostEphemeral.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts1.Chat.Reply.PostEphemeral.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts1.Chat.PostMessage: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/chat.postMessage"
        HTTP.Body.form(SlackContracts1.Chat.Request.PostMessage.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts1.Chat.Reply.PostMessage.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts1.Chat.Reply.PostMessage.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts1.Chat.ScheduleMessage: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/chat.scheduleMessage"
        HTTP.Body.form(SlackContracts1.Chat.Request.ScheduleMessage.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts1.Chat.Reply.ScheduleMessage.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts1.Chat.Reply.ScheduleMessage.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts1.Chat.Unfurl: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/chat.unfurl"
        HTTP.Body.form(SlackContracts1.Chat.Request.Unfurl.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts1.Chat.Reply.Unfurl.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts1.Chat.Reply.Unfurl.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts1.Chat.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/chat.update"
        HTTP.Body.form(SlackContracts1.Chat.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts1.Chat.Reply.Update.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts1.Chat.Reply.Update.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts1.Chat {
    public enum Request {}
}

extension SlackContracts1.Chat.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Delete: Hashable, Sendable, Form.Coded {
        public var ts: Double?
        public var channel: String?
        public var asUser: Bool?

        public init(ts: Double? = nil, channel: String? = nil, asUser: Bool? = nil) {
            self.ts = ts
            self.channel = channel
            self.asUser = asUser
        }
    }
}

extension SlackContracts1.Chat.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteScheduledMessage: Hashable, Sendable, Form.Coded {
        public var channel: String
        public var scheduledMessageId: String
        public var asUser: Bool?

        public init(channel: String, scheduledMessageId: String, asUser: Bool? = nil) {
            self.channel = channel
            self.scheduledMessageId = scheduledMessageId
            self.asUser = asUser
        }
    }
}

extension SlackContracts1.Chat.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetPermalinkQuery: Hashable, Sendable, Form.Coded {
        public var channel: String
        public var messageTs: String

        public init(channel: String, messageTs: String) {
            self.channel = channel
            self.messageTs = messageTs
        }
    }
}

extension SlackContracts1.Chat.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct MeMessage: Hashable, Sendable, Form.Coded {
        public var channel: String?
        public var text: String?

        public init(channel: String? = nil, text: String? = nil) {
            self.channel = channel
            self.text = text
        }
    }
}

extension SlackContracts1.Chat.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct PostEphemeral: Hashable, Sendable, Form.Coded {
        public var channel: String
        public var user: String
        public var asUser: Bool?
        public var attachments: String?
        public var blocks: String?
        public var iconEmoji: String?
        public var iconUrl: String?
        public var linkNames: Bool?
        public var parse: String?
        public var text: String?
        public var threadTs: String?
        public var username: String?

        public init(
            channel: String,
            user: String,
            asUser: Bool? = nil,
            attachments: String? = nil,
            blocks: String? = nil,
            iconEmoji: String? = nil,
            iconUrl: String? = nil,
            linkNames: Bool? = nil,
            parse: String? = nil,
            text: String? = nil,
            threadTs: String? = nil,
            username: String? = nil
        ) {
            self.channel = channel
            self.user = user
            self.asUser = asUser
            self.attachments = attachments
            self.blocks = blocks
            self.iconEmoji = iconEmoji
            self.iconUrl = iconUrl
            self.linkNames = linkNames
            self.parse = parse
            self.text = text
            self.threadTs = threadTs
            self.username = username
        }
    }
}

extension SlackContracts1.Chat.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct PostMessage: Hashable, Sendable, Form.Coded {
        public var channel: String
        public var asUser: String?
        public var attachments: String?
        public var blocks: String?
        public var iconEmoji: String?
        public var iconUrl: String?
        public var linkNames: Bool?
        public var mrkdwn: Bool?
        public var parse: String?
        public var replyBroadcast: Bool?
        public var text: String?
        public var threadTs: String?
        public var unfurlLinks: Bool?
        public var unfurlMedia: Bool?
        public var username: String?

        public init(
            channel: String,
            asUser: String? = nil,
            attachments: String? = nil,
            blocks: String? = nil,
            iconEmoji: String? = nil,
            iconUrl: String? = nil,
            linkNames: Bool? = nil,
            mrkdwn: Bool? = nil,
            parse: String? = nil,
            replyBroadcast: Bool? = nil,
            text: String? = nil,
            threadTs: String? = nil,
            unfurlLinks: Bool? = nil,
            unfurlMedia: Bool? = nil,
            username: String? = nil
        ) {
            self.channel = channel
            self.asUser = asUser
            self.attachments = attachments
            self.blocks = blocks
            self.iconEmoji = iconEmoji
            self.iconUrl = iconUrl
            self.linkNames = linkNames
            self.mrkdwn = mrkdwn
            self.parse = parse
            self.replyBroadcast = replyBroadcast
            self.text = text
            self.threadTs = threadTs
            self.unfurlLinks = unfurlLinks
            self.unfurlMedia = unfurlMedia
            self.username = username
        }
    }
}

extension SlackContracts1.Chat.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ScheduleMessage: Hashable, Sendable, Form.Coded {
        public var channel: String?
        public var text: String?
        public var postAt: String?
        public var parse: String?
        public var asUser: Bool?
        public var linkNames: Bool?
        public var attachments: String?
        public var blocks: String?
        public var unfurlLinks: Bool?
        public var unfurlMedia: Bool?
        public var threadTs: Double?
        public var replyBroadcast: Bool?

        public init(
            channel: String? = nil,
            text: String? = nil,
            postAt: String? = nil,
            parse: String? = nil,
            asUser: Bool? = nil,
            linkNames: Bool? = nil,
            attachments: String? = nil,
            blocks: String? = nil,
            unfurlLinks: Bool? = nil,
            unfurlMedia: Bool? = nil,
            threadTs: Double? = nil,
            replyBroadcast: Bool? = nil
        ) {
            self.channel = channel
            self.text = text
            self.postAt = postAt
            self.parse = parse
            self.asUser = asUser
            self.linkNames = linkNames
            self.attachments = attachments
            self.blocks = blocks
            self.unfurlLinks = unfurlLinks
            self.unfurlMedia = unfurlMedia
            self.threadTs = threadTs
            self.replyBroadcast = replyBroadcast
        }
    }
}

extension SlackContracts1.Chat.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Unfurl: Hashable, Sendable, Form.Coded {
        public var channel: String
        public var ts: String
        public var unfurls: String?
        public var userAuthMessage: String?
        public var userAuthRequired: Bool?
        public var userAuthUrl: String?

        public init(channel: String, ts: String, unfurls: String? = nil, userAuthMessage: String? = nil, userAuthRequired: Bool? = nil, userAuthUrl: String? = nil) {
            self.channel = channel
            self.ts = ts
            self.unfurls = unfurls
            self.userAuthMessage = userAuthMessage
            self.userAuthRequired = userAuthRequired
            self.userAuthUrl = userAuthUrl
        }
    }
}

extension SlackContracts1.Chat.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        public var channel: String
        public var ts: String
        public var asUser: String?
        public var attachments: String?
        public var blocks: String?
        public var linkNames: String?
        public var parse: String?
        public var text: String?

        public init(channel: String, ts: String, asUser: String? = nil, attachments: String? = nil, blocks: String? = nil, linkNames: String? = nil, parse: String? = nil, text: String? = nil) {
            self.channel = channel
            self.ts = ts
            self.asUser = asUser
            self.attachments = attachments
            self.blocks = blocks
            self.linkNames = linkNames
            self.parse = parse
            self.text = text
        }
    }
}

extension SlackContracts1.Chat {
    public enum Reply {}
}

extension SlackContracts1.Chat.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var channel: String
        public let ok: SlackContracts1.Chat.Reply.Delete.Ok
        public var ts: String

        public init(channel: String, ts: String) {
            self.channel = channel
            self.ts = ts
            self.ok = .`true`
        }

        private init(channel: String, ok: SlackContracts1.Chat.Reply.Delete.Ok, ts: String) {
            self.channel = channel
            self.ok = ok
            self.ts = ts
        }
    }
}

extension SlackContracts1.Chat.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteScheduledMessage: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts1.Chat.Reply.DeleteScheduledMessage.Ok

        public init() {
            self.ok = .`true`
        }

        private init(ok: SlackContracts1.Chat.Reply.DeleteScheduledMessage.Ok) {
            self.ok = ok
        }
    }
}

extension SlackContracts1.Chat.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetPermalink: Hashable, Sendable, JSON.Coded {
        public var channel: String
        public let ok: SlackContracts1.Chat.Reply.GetPermalink.Ok
        public var permalink: Coder::Coder.Text<IETF.RFC.`3986`.URI>

        public init(channel: String, permalink: Coder::Coder.Text<IETF.RFC.`3986`.URI>) {
            self.channel = channel
            self.permalink = permalink
            self.ok = .`true`
        }

        private init(channel: String, ok: SlackContracts1.Chat.Reply.GetPermalink.Ok, permalink: Coder::Coder.Text<IETF.RFC.`3986`.URI>) {
            self.channel = channel
            self.ok = ok
            self.permalink = permalink
        }
    }
}

extension SlackContracts1.Chat.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MeMessage: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts1.Chat.Reply.MeMessage.Ok
        public var channel: String?
        public var ts: String?

        public init(channel: String? = nil, ts: String? = nil) {
            self.channel = channel
            self.ts = ts
            self.ok = .`true`
        }

        private init(ok: SlackContracts1.Chat.Reply.MeMessage.Ok, channel: String?, ts: String?) {
            self.ok = ok
            self.channel = channel
            self.ts = ts
        }
    }
}

extension SlackContracts1.Chat.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostEphemeral: Hashable, Sendable, JSON.Coded {
        public var messageTs: String
        public let ok: SlackContracts1.Chat.Reply.PostEphemeral.Ok

        public init(messageTs: String) {
            self.messageTs = messageTs
            self.ok = .`true`
        }

        private init(messageTs: String, ok: SlackContracts1.Chat.Reply.PostEphemeral.Ok) {
            self.messageTs = messageTs
            self.ok = ok
        }
    }
}

extension SlackContracts1.Chat.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostMessage: Hashable, Sendable, JSON.Coded {
        public var channel: String
        public var message: Slack.ObjsMessage
        public let ok: SlackContracts1.Chat.Reply.PostMessage.Ok
        public var ts: String

        @inline(never)
        public init(channel: String, message: Slack.ObjsMessage, ts: String) {
            self.channel = channel
            self.message = message
            self.ts = ts
            self.ok = .`true`
        }

        private init(channel: String, message: Slack.ObjsMessage, ok: SlackContracts1.Chat.Reply.PostMessage.Ok, ts: String) {
            self.channel = channel
            self.message = message
            self.ok = ok
            self.ts = ts
        }
    }
}

extension SlackContracts1.Chat.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScheduleMessage: Hashable, Sendable, JSON.Coded {
        public var channel: String
        public var message: SlackContracts1.Chat.Reply.ScheduleMessage.Message
        public let ok: SlackContracts1.Chat.Reply.ScheduleMessage.Ok
        public var postAt: JSON
        public var scheduledMessageId: String

        public init(channel: String, message: SlackContracts1.Chat.Reply.ScheduleMessage.Message, postAt: JSON, scheduledMessageId: String) {
            self.channel = channel
            self.message = message
            self.postAt = postAt
            self.scheduledMessageId = scheduledMessageId
            self.ok = .`true`
        }

        private init(channel: String, message: SlackContracts1.Chat.Reply.ScheduleMessage.Message, ok: SlackContracts1.Chat.Reply.ScheduleMessage.Ok, postAt: JSON, scheduledMessageId: String) {
            self.channel = channel
            self.message = message
            self.ok = ok
            self.postAt = postAt
            self.scheduledMessageId = scheduledMessageId
        }
    }
}

extension SlackContracts1.Chat.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Unfurl: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts1.Chat.Reply.Unfurl.Ok

        public init() {
            self.ok = .`true`
        }

        private init(ok: SlackContracts1.Chat.Reply.Unfurl.Ok) {
            self.ok = ok
        }
    }
}

extension SlackContracts1.Chat.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var channel: String
        public var message: SlackContracts1.Chat.Reply.Update.Message
        public let ok: SlackContracts1.Chat.Reply.Update.Ok
        public var text: String
        public var ts: String

        public init(channel: String, message: SlackContracts1.Chat.Reply.Update.Message, text: String, ts: String) {
            self.channel = channel
            self.message = message
            self.text = text
            self.ts = ts
            self.ok = .`true`
        }

        private init(channel: String, message: SlackContracts1.Chat.Reply.Update.Message, ok: SlackContracts1.Chat.Reply.Update.Ok, text: String, ts: String) {
            self.channel = channel
            self.message = message
            self.ok = ok
            self.text = text
            self.ts = ts
        }
    }
}

extension SlackContracts1.Chat.Reply.Delete.Ok {
    public static var coder: Slack.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension SlackContracts1.Chat.Reply.Delete {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts1.Chat.Reply.DeleteScheduledMessage.Ok {
    public static var coder: Slack.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension SlackContracts1.Chat.Reply.DeleteScheduledMessage {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts1.Chat.Reply.GetPermalink.Ok {
    public static var coder: Slack.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension SlackContracts1.Chat.Reply.GetPermalink {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts1.Chat.Reply.MeMessage.Ok {
    public static var coder: Slack.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension SlackContracts1.Chat.Reply.MeMessage {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts1.Chat.Reply.PostEphemeral.Ok {
    public static var coder: Slack.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension SlackContracts1.Chat.Reply.PostEphemeral {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts1.Chat.Reply.PostMessage.Ok {
    public static var coder: Slack.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension SlackContracts1.Chat.Reply.PostMessage {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts1.Chat.Reply.ScheduleMessage.Ok {
    public static var coder: Slack.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension SlackContracts1.Chat.Reply.ScheduleMessage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Message: Hashable, Sendable, JSON.Coded {
        public var botId: String
        public var text: String
        public var type: String
        public var botProfile: Slack.ObjsBotProfile?
        public var team: String?
        public var user: String?
        public var username: String?

        public init(botId: String, text: String, type: String, botProfile: Slack.ObjsBotProfile? = nil, team: String? = nil, user: String? = nil, username: String? = nil) {
            self.botId = botId
            self.text = text
            self.type = type
            self.botProfile = botProfile
            self.team = team
            self.user = user
            self.username = username
        }
    }
}

extension SlackContracts1.Chat.Reply.ScheduleMessage {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts1.Chat.Reply.Unfurl.Ok {
    public static var coder: Slack.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension SlackContracts1.Chat.Reply.Unfurl {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts1.Chat.Reply.Update.Ok {
    public static var coder: Slack.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension SlackContracts1.Chat.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Message: Hashable, Sendable, JSON.Coded {
        public var text: String
        public var attachments: [JSON]?
        public var blocks: JSON?

        public init(text: String, attachments: [JSON]? = nil, blocks: JSON? = nil) {
            self.text = text
            self.attachments = attachments
            self.blocks = blocks
        }
    }
}

extension SlackContracts1.Chat.Reply.Update {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
