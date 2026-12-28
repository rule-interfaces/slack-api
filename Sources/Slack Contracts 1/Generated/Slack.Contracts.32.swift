public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Slack_Types

extension SlackContracts1.Chat {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ScheduledMessages: ScheduledMessages.Interface, Sendable {
        public protocol Interface {
            func list(_ query: SlackContracts1.Chat.ScheduledMessages.Request.ListQuery) async throws(Slack.Failure) -> SlackContracts1.Chat.ScheduledMessages.Reply.List
        }
    }
}

extension SlackContracts1.Chat.ScheduledMessages: HTTP.Interface {}

extension SlackContracts1.Chat.ScheduledMessages.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/chat.scheduledMessages.list"
        HTTP.Query.form(SlackContracts1.Chat.ScheduledMessages.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts1.Chat.ScheduledMessages.Reply.List.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts1.Chat.ScheduledMessages.Reply.List.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts1.Chat.ScheduledMessages {
    public enum Request {}
}

extension SlackContracts1.Chat.ScheduledMessages.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var channel: String?
        public var latest: Double?
        public var oldest: Double?
        public var limit: Int64?
        public var cursor: String?

        public init(channel: String? = nil, latest: Double? = nil, oldest: Double? = nil, limit: Int64? = nil, cursor: String? = nil) {
            self.channel = channel
            self.latest = latest
            self.oldest = oldest
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension SlackContracts1.Chat.ScheduledMessages {
    public enum Reply {}
}

extension SlackContracts1.Chat.ScheduledMessages.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts1.Chat.ScheduledMessages.Reply.List.Ok
        public var responseMetadata: SlackContracts1.Chat.ScheduledMessages.Reply.List.ResponseMetadata
        public var scheduledMessages: [SlackContracts1.Chat.ScheduledMessages.Reply.List.ScheduledMessages]

        public init(responseMetadata: SlackContracts1.Chat.ScheduledMessages.Reply.List.ResponseMetadata, scheduledMessages: [SlackContracts1.Chat.ScheduledMessages.Reply.List.ScheduledMessages]) {
            self.responseMetadata = responseMetadata
            self.scheduledMessages = scheduledMessages
            self.ok = .`true`
        }

        private init(
            ok: SlackContracts1.Chat.ScheduledMessages.Reply.List.Ok,
            responseMetadata: SlackContracts1.Chat.ScheduledMessages.Reply.List.ResponseMetadata,
            scheduledMessages: [SlackContracts1.Chat.ScheduledMessages.Reply.List.ScheduledMessages]
        ) {
            self.ok = ok
            self.responseMetadata = responseMetadata
            self.scheduledMessages = scheduledMessages
        }
    }
}

extension SlackContracts1.Chat.ScheduledMessages.Reply.List.Ok {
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

extension SlackContracts1.Chat.ScheduledMessages.Reply.List {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts1.Chat.ScheduledMessages.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseMetadata: Hashable, Sendable, JSON.Coded {
        public var nextCursor: String

        public init(nextCursor: String) {
            self.nextCursor = nextCursor
        }
    }
}

extension SlackContracts1.Chat.ScheduledMessages.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScheduledMessages: Hashable, Sendable, JSON.Coded {
        public var channelId: String
        public var dateCreated: Int64
        public var id: JSON
        public var postAt: Int64
        public var text: String?

        public init(channelId: String, dateCreated: Int64, id: JSON, postAt: Int64, text: String? = nil) {
            self.channelId = channelId
            self.dateCreated = dateCreated
            self.id = id
            self.postAt = postAt
            self.text = text
        }
    }
}
