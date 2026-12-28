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

extension SlackContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Conversations: Conversations.Interface, Sendable {
        public protocol Interface {
            func archive(_ request: SlackContracts2.Conversations.Request.Archive) async throws(Slack.Failure) -> SlackContracts2.Conversations.Reply.Archive
            func close(_ request: SlackContracts2.Conversations.Request.Close) async throws(Slack.Failure) -> SlackContracts2.Conversations.Reply.Close
            func create(_ request: SlackContracts2.Conversations.Request.Create) async throws(Slack.Failure) -> SlackContracts2.Conversations.Reply.Create
            func history(_ query: SlackContracts2.Conversations.Request.HistoryQuery) async throws(Slack.Failure) -> SlackContracts2.Conversations.Reply.History
            func info(_ query: SlackContracts2.Conversations.Request.InfoQuery) async throws(Slack.Failure) -> SlackContracts2.Conversations.Reply.Info
            func invite(_ request: SlackContracts2.Conversations.Request.Invite) async throws(Slack.Failure) -> SlackContracts2.Conversations.Reply.Invite
            func join(_ request: SlackContracts2.Conversations.Request.Join) async throws(Slack.Failure) -> SlackContracts2.Conversations.Reply.Join
            func kick(_ request: SlackContracts2.Conversations.Request.Kick) async throws(Slack.Failure) -> SlackContracts2.Conversations.Reply.Kick
            func leave(_ request: SlackContracts2.Conversations.Request.Leave) async throws(Slack.Failure) -> SlackContracts2.Conversations.Reply.Leave
            func list(_ query: SlackContracts2.Conversations.Request.ListQuery) async throws(Slack.Failure) -> SlackContracts2.Conversations.Reply.List
            func mark(_ request: SlackContracts2.Conversations.Request.Mark) async throws(Slack.Failure) -> SlackContracts2.Conversations.Reply.Mark
            func members(_ query: SlackContracts2.Conversations.Request.MembersQuery) async throws(Slack.Failure) -> SlackContracts2.Conversations.Reply.Members
            func open(_ request: SlackContracts2.Conversations.Request.Open) async throws(Slack.Failure) -> SlackContracts2.Conversations.Reply.Open
            func rename(_ request: SlackContracts2.Conversations.Request.Rename) async throws(Slack.Failure) -> SlackContracts2.Conversations.Reply.Rename
            func replies(_ query: SlackContracts2.Conversations.Request.RepliesQuery) async throws(Slack.Failure) -> SlackContracts2.Conversations.Reply.Replies
            func setPurpose(_ request: SlackContracts2.Conversations.Request.SetPurpose) async throws(Slack.Failure) -> SlackContracts2.Conversations.Reply.SetPurpose
            func setTopic(_ request: SlackContracts2.Conversations.Request.SetTopic) async throws(Slack.Failure) -> SlackContracts2.Conversations.Reply.SetTopic
            func unarchive(_ request: SlackContracts2.Conversations.Request.Unarchive) async throws(Slack.Failure) -> SlackContracts2.Conversations.Reply.Unarchive
        }
    }
}

extension SlackContracts2.Conversations: HTTP.Interface {}

extension SlackContracts2.Conversations.Archive: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/conversations.archive"
        HTTP.Body.form(SlackContracts2.Conversations.Request.Archive.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Conversations.Reply.Archive.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Conversations.Reply.Archive.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Conversations.Close: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/conversations.close"
        HTTP.Body.form(SlackContracts2.Conversations.Request.Close.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Conversations.Reply.Close.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Conversations.Reply.Close.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Conversations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/conversations.create"
        HTTP.Body.form(SlackContracts2.Conversations.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Conversations.Reply.Create.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Conversations.Reply.Create.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Conversations.History: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/conversations.history"
        HTTP.Query.form(SlackContracts2.Conversations.Request.HistoryQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Conversations.Reply.History.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Conversations.Reply.History.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Conversations.Info: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/conversations.info"
        HTTP.Query.form(SlackContracts2.Conversations.Request.InfoQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Conversations.Reply.Info.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Conversations.Reply.Info.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Conversations.Invite: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/conversations.invite"
        HTTP.Body.form(SlackContracts2.Conversations.Request.Invite.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Conversations.Reply.Invite.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Conversations.Reply.Invite.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Conversations.Join: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/conversations.join"
        HTTP.Body.form(SlackContracts2.Conversations.Request.Join.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Conversations.Reply.Join.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Conversations.Reply.Join.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Conversations.Kick: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/conversations.kick"
        HTTP.Body.form(SlackContracts2.Conversations.Request.Kick.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Conversations.Reply.Kick.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Conversations.Reply.Kick.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Conversations.Leave: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/conversations.leave"
        HTTP.Body.form(SlackContracts2.Conversations.Request.Leave.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Conversations.Reply.Leave.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Conversations.Reply.Leave.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Conversations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/conversations.list"
        HTTP.Query.form(SlackContracts2.Conversations.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Conversations.Reply.List.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Conversations.Reply.List.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Conversations.Mark: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/conversations.mark"
        HTTP.Body.form(SlackContracts2.Conversations.Request.Mark.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Conversations.Reply.Mark.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Conversations.Reply.Mark.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Conversations.Members: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/conversations.members"
        HTTP.Query.form(SlackContracts2.Conversations.Request.MembersQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Conversations.Reply.Members.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Conversations.Reply.Members.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Conversations.Open: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/conversations.open"
        HTTP.Body.form(SlackContracts2.Conversations.Request.Open.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Conversations.Reply.Open.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Conversations.Reply.Open.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Conversations.Rename: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/conversations.rename"
        HTTP.Body.form(SlackContracts2.Conversations.Request.Rename.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Conversations.Reply.Rename.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Conversations.Reply.Rename.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Conversations.Replies: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/conversations.replies"
        HTTP.Query.form(SlackContracts2.Conversations.Request.RepliesQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Conversations.Reply.Replies.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Conversations.Reply.Replies.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Conversations.SetPurpose: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/conversations.setPurpose"
        HTTP.Body.form(SlackContracts2.Conversations.Request.SetPurpose.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Conversations.Reply.SetPurpose.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Conversations.Reply.SetPurpose.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Conversations.SetTopic: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/conversations.setTopic"
        HTTP.Body.form(SlackContracts2.Conversations.Request.SetTopic.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Conversations.Reply.SetTopic.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Conversations.Reply.SetTopic.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Conversations.Unarchive: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/conversations.unarchive"
        HTTP.Body.form(SlackContracts2.Conversations.Request.Unarchive.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Conversations.Reply.Unarchive.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Conversations.Reply.Unarchive.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Conversations {
    public enum Request {}
}

extension SlackContracts2.Conversations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Archive: Hashable, Sendable, Form.Coded {
        public var channel: String?

        public init(channel: String? = nil) {
            self.channel = channel
        }
    }
}

extension SlackContracts2.Conversations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Close: Hashable, Sendable, Form.Coded {
        public var channel: String?

        public init(channel: String? = nil) {
            self.channel = channel
        }
    }
}

extension SlackContracts2.Conversations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var name: String?
        public var isPrivate: Bool?

        public init(name: String? = nil, isPrivate: Bool? = nil) {
            self.name = name
            self.isPrivate = isPrivate
        }
    }
}

extension SlackContracts2.Conversations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct HistoryQuery: Hashable, Sendable, Form.Coded {
        public var channel: String?
        public var latest: Double?
        public var oldest: Double?
        public var inclusive: Bool?
        public var limit: Int64?
        public var cursor: String?

        public init(channel: String? = nil, latest: Double? = nil, oldest: Double? = nil, inclusive: Bool? = nil, limit: Int64? = nil, cursor: String? = nil) {
            self.channel = channel
            self.latest = latest
            self.oldest = oldest
            self.inclusive = inclusive
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension SlackContracts2.Conversations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct InfoQuery: Hashable, Sendable, Form.Coded {
        public var channel: String?
        public var includeLocale: Bool?
        public var includeNumMembers: Bool?

        public init(channel: String? = nil, includeLocale: Bool? = nil, includeNumMembers: Bool? = nil) {
            self.channel = channel
            self.includeLocale = includeLocale
            self.includeNumMembers = includeNumMembers
        }
    }
}

extension SlackContracts2.Conversations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Invite: Hashable, Sendable, Form.Coded {
        public var channel: String?
        public var users: String?

        public init(channel: String? = nil, users: String? = nil) {
            self.channel = channel
            self.users = users
        }
    }
}

extension SlackContracts2.Conversations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Join: Hashable, Sendable, Form.Coded {
        public var channel: String?

        public init(channel: String? = nil) {
            self.channel = channel
        }
    }
}

extension SlackContracts2.Conversations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Kick: Hashable, Sendable, Form.Coded {
        public var channel: String?
        public var user: String?

        public init(channel: String? = nil, user: String? = nil) {
            self.channel = channel
            self.user = user
        }
    }
}

extension SlackContracts2.Conversations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Leave: Hashable, Sendable, Form.Coded {
        public var channel: String?

        public init(channel: String? = nil) {
            self.channel = channel
        }
    }
}

extension SlackContracts2.Conversations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var excludeArchived: Bool?
        public var types: String?
        public var limit: Int64?
        public var cursor: String?

        public init(excludeArchived: Bool? = nil, types: String? = nil, limit: Int64? = nil, cursor: String? = nil) {
            self.excludeArchived = excludeArchived
            self.types = types
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension SlackContracts2.Conversations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Mark: Hashable, Sendable, Form.Coded {
        public var channel: String?
        public var ts: Double?

        public init(channel: String? = nil, ts: Double? = nil) {
            self.channel = channel
            self.ts = ts
        }
    }
}

extension SlackContracts2.Conversations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct MembersQuery: Hashable, Sendable, Form.Coded {
        public var channel: String?
        public var limit: Int64?
        public var cursor: String?

        public init(channel: String? = nil, limit: Int64? = nil, cursor: String? = nil) {
            self.channel = channel
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension SlackContracts2.Conversations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Open: Hashable, Sendable, Form.Coded {
        public var channel: String?
        public var users: String?
        public var returnIm: Bool?

        public init(channel: String? = nil, users: String? = nil, returnIm: Bool? = nil) {
            self.channel = channel
            self.users = users
            self.returnIm = returnIm
        }
    }
}

extension SlackContracts2.Conversations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Rename: Hashable, Sendable, Form.Coded {
        public var channel: String?
        public var name: String?

        public init(channel: String? = nil, name: String? = nil) {
            self.channel = channel
            self.name = name
        }
    }
}

extension SlackContracts2.Conversations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct RepliesQuery: Hashable, Sendable, Form.Coded {
        public var channel: String?
        public var ts: Double?
        public var latest: Double?
        public var oldest: Double?
        public var inclusive: Bool?
        public var limit: Int64?
        public var cursor: String?

        public init(channel: String? = nil, ts: Double? = nil, latest: Double? = nil, oldest: Double? = nil, inclusive: Bool? = nil, limit: Int64? = nil, cursor: String? = nil) {
            self.channel = channel
            self.ts = ts
            self.latest = latest
            self.oldest = oldest
            self.inclusive = inclusive
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension SlackContracts2.Conversations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SetPurpose: Hashable, Sendable, Form.Coded {
        public var channel: String?
        public var purpose: String?

        public init(channel: String? = nil, purpose: String? = nil) {
            self.channel = channel
            self.purpose = purpose
        }
    }
}

extension SlackContracts2.Conversations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SetTopic: Hashable, Sendable, Form.Coded {
        public var channel: String?
        public var topic: String?

        public init(channel: String? = nil, topic: String? = nil) {
            self.channel = channel
            self.topic = topic
        }
    }
}

extension SlackContracts2.Conversations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Unarchive: Hashable, Sendable, Form.Coded {
        public var channel: String?

        public init(channel: String? = nil) {
            self.channel = channel
        }
    }
}

extension SlackContracts2.Conversations {
    public enum Reply {}
}

extension SlackContracts2.Conversations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Archive: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts2.Conversations.Reply.Archive.Ok

        public init() {
            self.ok = .`true`
        }

        private init(ok: SlackContracts2.Conversations.Reply.Archive.Ok) {
            self.ok = ok
        }
    }
}

extension SlackContracts2.Conversations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Close: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts2.Conversations.Reply.Close.Ok
        public var alreadyClosed: Bool?
        public var noOp: Bool?

        public init(alreadyClosed: Bool? = nil, noOp: Bool? = nil) {
            self.alreadyClosed = alreadyClosed
            self.noOp = noOp
            self.ok = .`true`
        }

        private init(ok: SlackContracts2.Conversations.Reply.Close.Ok, alreadyClosed: Bool?, noOp: Bool?) {
            self.ok = ok
            self.alreadyClosed = alreadyClosed
            self.noOp = noOp
        }
    }
}

extension SlackContracts2.Conversations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var channel: Slack.ObjsConversation
        public let ok: SlackContracts2.Conversations.Reply.Create.Ok

        @inline(never)
        public init(channel: Slack.ObjsConversation) {
            self.channel = channel
            self.ok = .`true`
        }

        private init(channel: Slack.ObjsConversation, ok: SlackContracts2.Conversations.Reply.Create.Ok) {
            self.channel = channel
            self.ok = ok
        }
    }
}

extension SlackContracts2.Conversations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct History: Hashable, Sendable, JSON.Coded {
        public var hasMore: Bool
        public var messages: [Slack.ObjsMessage]
        public let ok: SlackContracts2.Conversations.Reply.History.Ok
        public var pinCount: Int64
        public var channelActionsCount: Int64?
        public var channelActionsTs: JSON?

        public init(hasMore: Bool, messages: [Slack.ObjsMessage], pinCount: Int64, channelActionsCount: Int64? = nil, channelActionsTs: JSON? = nil) {
            self.hasMore = hasMore
            self.messages = messages
            self.pinCount = pinCount
            self.channelActionsCount = channelActionsCount
            self.channelActionsTs = channelActionsTs
            self.ok = .`true`
        }

        private init(hasMore: Bool, messages: [Slack.ObjsMessage], ok: SlackContracts2.Conversations.Reply.History.Ok, pinCount: Int64, channelActionsCount: Int64?, channelActionsTs: JSON?) {
            self.hasMore = hasMore
            self.messages = messages
            self.ok = ok
            self.pinCount = pinCount
            self.channelActionsCount = channelActionsCount
            self.channelActionsTs = channelActionsTs
        }
    }
}

extension SlackContracts2.Conversations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Info: Hashable, Sendable, JSON.Coded {
        public var channel: Slack.ObjsConversation
        public let ok: SlackContracts2.Conversations.Reply.Info.Ok

        @inline(never)
        public init(channel: Slack.ObjsConversation) {
            self.channel = channel
            self.ok = .`true`
        }

        private init(channel: Slack.ObjsConversation, ok: SlackContracts2.Conversations.Reply.Info.Ok) {
            self.channel = channel
            self.ok = ok
        }
    }
}

extension SlackContracts2.Conversations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Invite: Hashable, Sendable, JSON.Coded {
        public var channel: Slack.ObjsConversation
        public let ok: SlackContracts2.Conversations.Reply.Invite.Ok

        @inline(never)
        public init(channel: Slack.ObjsConversation) {
            self.channel = channel
            self.ok = .`true`
        }

        private init(channel: Slack.ObjsConversation, ok: SlackContracts2.Conversations.Reply.Invite.Ok) {
            self.channel = channel
            self.ok = ok
        }
    }
}

extension SlackContracts2.Conversations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Join: Hashable, Sendable, JSON.Coded {
        public var channel: Slack.ObjsConversation
        public let ok: SlackContracts2.Conversations.Reply.Join.Ok
        public var responseMetadata: SlackContracts2.Conversations.Reply.Join.ResponseMetadata?
        public var warning: String?

        @inline(never)
        public init(channel: Slack.ObjsConversation, responseMetadata: SlackContracts2.Conversations.Reply.Join.ResponseMetadata? = nil, warning: String? = nil) {
            self.channel = channel
            self.responseMetadata = responseMetadata
            self.warning = warning
            self.ok = .`true`
        }

        private init(channel: Slack.ObjsConversation, ok: SlackContracts2.Conversations.Reply.Join.Ok, responseMetadata: SlackContracts2.Conversations.Reply.Join.ResponseMetadata?, warning: String?) {
            self.channel = channel
            self.ok = ok
            self.responseMetadata = responseMetadata
            self.warning = warning
        }
    }
}

extension SlackContracts2.Conversations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Kick: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts2.Conversations.Reply.Kick.Ok

        public init() {
            self.ok = .`true`
        }

        private init(ok: SlackContracts2.Conversations.Reply.Kick.Ok) {
            self.ok = ok
        }
    }
}

extension SlackContracts2.Conversations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Leave: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts2.Conversations.Reply.Leave.Ok
        public var notInChannel: Bool?

        public init(notInChannel: Bool? = nil) {
            self.notInChannel = notInChannel
            self.ok = .`true`
        }

        private init(ok: SlackContracts2.Conversations.Reply.Leave.Ok, notInChannel: Bool?) {
            self.ok = ok
            self.notInChannel = notInChannel
        }
    }
}

extension SlackContracts2.Conversations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var channels: [Slack.ObjsConversation]
        public let ok: SlackContracts2.Conversations.Reply.List.Ok
        public var responseMetadata: SlackContracts2.Conversations.Reply.List.ResponseMetadata?

        public init(channels: [Slack.ObjsConversation], responseMetadata: SlackContracts2.Conversations.Reply.List.ResponseMetadata? = nil) {
            self.channels = channels
            self.responseMetadata = responseMetadata
            self.ok = .`true`
        }

        private init(channels: [Slack.ObjsConversation], ok: SlackContracts2.Conversations.Reply.List.Ok, responseMetadata: SlackContracts2.Conversations.Reply.List.ResponseMetadata?) {
            self.channels = channels
            self.ok = ok
            self.responseMetadata = responseMetadata
        }
    }
}

extension SlackContracts2.Conversations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mark: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts2.Conversations.Reply.Mark.Ok

        public init() {
            self.ok = .`true`
        }

        private init(ok: SlackContracts2.Conversations.Reply.Mark.Ok) {
            self.ok = ok
        }
    }
}

extension SlackContracts2.Conversations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Members: Hashable, Sendable, JSON.Coded {
        public var members: [String]
        public let ok: SlackContracts2.Conversations.Reply.Members.Ok
        public var responseMetadata: SlackContracts2.Conversations.Reply.Members.ResponseMetadata

        public init(members: [String], responseMetadata: SlackContracts2.Conversations.Reply.Members.ResponseMetadata) {
            self.members = members
            self.responseMetadata = responseMetadata
            self.ok = .`true`
        }

        private init(members: [String], ok: SlackContracts2.Conversations.Reply.Members.Ok, responseMetadata: SlackContracts2.Conversations.Reply.Members.ResponseMetadata) {
            self.members = members
            self.ok = ok
            self.responseMetadata = responseMetadata
        }
    }
}

extension SlackContracts2.Conversations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Open: Hashable, Sendable, JSON.Coded {
        public var channel: SlackContracts2.Conversations.Reply.Open.Channel
        public let ok: SlackContracts2.Conversations.Reply.Open.Ok
        public var alreadyOpen: Bool?
        public var noOp: Bool?

        @inline(never)
        public init(channel: SlackContracts2.Conversations.Reply.Open.Channel, alreadyOpen: Bool? = nil, noOp: Bool? = nil) {
            self.channel = channel
            self.alreadyOpen = alreadyOpen
            self.noOp = noOp
            self.ok = .`true`
        }

        private init(channel: SlackContracts2.Conversations.Reply.Open.Channel, ok: SlackContracts2.Conversations.Reply.Open.Ok, alreadyOpen: Bool?, noOp: Bool?) {
            self.channel = channel
            self.ok = ok
            self.alreadyOpen = alreadyOpen
            self.noOp = noOp
        }
    }
}

extension SlackContracts2.Conversations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rename: Hashable, Sendable, JSON.Coded {
        public var channel: Slack.ObjsConversation
        public let ok: SlackContracts2.Conversations.Reply.Rename.Ok

        @inline(never)
        public init(channel: Slack.ObjsConversation) {
            self.channel = channel
            self.ok = .`true`
        }

        private init(channel: Slack.ObjsConversation, ok: SlackContracts2.Conversations.Reply.Rename.Ok) {
            self.channel = channel
            self.ok = ok
        }
    }
}

extension SlackContracts2.Conversations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replies: Hashable, Sendable, JSON.Coded {
        public var messages: [SlackContracts2.Conversations.Reply.Replies.Messages]
        public let ok: SlackContracts2.Conversations.Reply.Replies.Ok
        public var hasMore: Bool?

        public init(messages: [SlackContracts2.Conversations.Reply.Replies.Messages], hasMore: Bool? = nil) {
            self.messages = messages
            self.hasMore = hasMore
            self.ok = .`true`
        }

        private init(messages: [SlackContracts2.Conversations.Reply.Replies.Messages], ok: SlackContracts2.Conversations.Reply.Replies.Ok, hasMore: Bool?) {
            self.messages = messages
            self.ok = ok
            self.hasMore = hasMore
        }
    }
}

extension SlackContracts2.Conversations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetPurpose: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts2.Conversations.Reply.SetPurpose.Ok
        public var channel: Slack.ObjsConversation?

        @inline(never)
        public init(channel: Slack.ObjsConversation? = nil) {
            self.channel = channel
            self.ok = .`true`
        }

        private init(ok: SlackContracts2.Conversations.Reply.SetPurpose.Ok, channel: Slack.ObjsConversation?) {
            self.ok = ok
            self.channel = channel
        }
    }
}

extension SlackContracts2.Conversations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetTopic: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts2.Conversations.Reply.SetTopic.Ok
        public var channel: Slack.ObjsConversation?

        @inline(never)
        public init(channel: Slack.ObjsConversation? = nil) {
            self.channel = channel
            self.ok = .`true`
        }

        private init(ok: SlackContracts2.Conversations.Reply.SetTopic.Ok, channel: Slack.ObjsConversation?) {
            self.ok = ok
            self.channel = channel
        }
    }
}

extension SlackContracts2.Conversations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Unarchive: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts2.Conversations.Reply.Unarchive.Ok

        public init() {
            self.ok = .`true`
        }

        private init(ok: SlackContracts2.Conversations.Reply.Unarchive.Ok) {
            self.ok = ok
        }
    }
}

extension SlackContracts2.Conversations.Reply.Archive.Ok {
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

extension SlackContracts2.Conversations.Reply.Archive {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts2.Conversations.Reply.Close.Ok {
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

extension SlackContracts2.Conversations.Reply.Close {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts2.Conversations.Reply.Create.Ok {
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

extension SlackContracts2.Conversations.Reply.Create {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts2.Conversations.Reply.History.Ok {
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

extension SlackContracts2.Conversations.Reply.History {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts2.Conversations.Reply.Info.Ok {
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

extension SlackContracts2.Conversations.Reply.Info {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts2.Conversations.Reply.Invite.Ok {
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

extension SlackContracts2.Conversations.Reply.Invite {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts2.Conversations.Reply.Join.Ok {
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

extension SlackContracts2.Conversations.Reply.Join {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts2.Conversations.Reply.Join {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseMetadata: Hashable, Sendable, JSON.Coded {
        public var warnings: [String]?

        public init(warnings: [String]? = nil) {
            self.warnings = warnings
        }
    }
}

extension SlackContracts2.Conversations.Reply.Kick.Ok {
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

extension SlackContracts2.Conversations.Reply.Kick {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts2.Conversations.Reply.Leave.Ok {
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

extension SlackContracts2.Conversations.Reply.Leave {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts2.Conversations.Reply.List.Ok {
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

extension SlackContracts2.Conversations.Reply.List {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts2.Conversations.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseMetadata: Hashable, Sendable, JSON.Coded {
        public var nextCursor: String

        public init(nextCursor: String) {
            self.nextCursor = nextCursor
        }
    }
}

extension SlackContracts2.Conversations.Reply.Mark.Ok {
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

extension SlackContracts2.Conversations.Reply.Mark {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts2.Conversations.Reply.Members.Ok {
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

extension SlackContracts2.Conversations.Reply.Members {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts2.Conversations.Reply.Members {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseMetadata: Hashable, Sendable, JSON.Coded {
        public var nextCursor: String

        public init(nextCursor: String) {
            self.nextCursor = nextCursor
        }
    }
}

extension SlackContracts2.Conversations.Reply.Open.Ok {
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

extension SlackContracts2.Conversations.Reply.Open {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Channel: Hashable, Sendable, JSON.Coded {
        public var created: String?
        public var id: String?
        public var isIm: Bool?
        public var isOpen: Bool?
        public var lastRead: String?
        public var latest: Slack.ObjsMessage?
        public var unreadCount: Double?
        public var unreadCountDisplay: Double?
        public var user: String?

        @inline(never)
        public init(
            created: String? = nil,
            id: String? = nil,
            isIm: Bool? = nil,
            isOpen: Bool? = nil,
            lastRead: String? = nil,
            latest: Slack.ObjsMessage? = nil,
            unreadCount: Double? = nil,
            unreadCountDisplay: Double? = nil,
            user: String? = nil
        ) {
            self.created = created
            self.id = id
            self.isIm = isIm
            self.isOpen = isOpen
            self.lastRead = lastRead
            self.latest = latest
            self.unreadCount = unreadCount
            self.unreadCountDisplay = unreadCountDisplay
            self.user = user
        }
    }
}

extension SlackContracts2.Conversations.Reply.Open {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts2.Conversations.Reply.Rename.Ok {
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

extension SlackContracts2.Conversations.Reply.Rename {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts2.Conversations.Reply.Replies.Ok {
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

extension SlackContracts2.Conversations.Reply.Replies {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public var text: String
        public var threadTs: String
        public var ts: String
        public var type: String
        public var user: String
        public var lastRead: String?
        public var latestReply: String?
        public var replyCount: Int64?
        public var replyUsers: [String]?
        public var replyUsersCount: Int64?
        public var sourceTeam: String?
        public var subscribed: Bool?
        public var team: String?
        public var unreadCount: Int64?
        public var userProfile: Slack.ObjsUserProfileShort?
        public var userTeam: String?
        public var isStarred: Bool?
        public var parentUserId: String?

        public init(
            text: String,
            threadTs: String,
            ts: String,
            type: String,
            user: String,
            lastRead: String? = nil,
            latestReply: String? = nil,
            replyCount: Int64? = nil,
            replyUsers: [String]? = nil,
            replyUsersCount: Int64? = nil,
            sourceTeam: String? = nil,
            subscribed: Bool? = nil,
            team: String? = nil,
            unreadCount: Int64? = nil,
            userProfile: Slack.ObjsUserProfileShort? = nil,
            userTeam: String? = nil,
            isStarred: Bool? = nil,
            parentUserId: String? = nil
        ) {
            self.text = text
            self.threadTs = threadTs
            self.ts = ts
            self.type = type
            self.user = user
            self.lastRead = lastRead
            self.latestReply = latestReply
            self.replyCount = replyCount
            self.replyUsers = replyUsers
            self.replyUsersCount = replyUsersCount
            self.sourceTeam = sourceTeam
            self.subscribed = subscribed
            self.team = team
            self.unreadCount = unreadCount
            self.userProfile = userProfile
            self.userTeam = userTeam
            self.isStarred = isStarred
            self.parentUserId = parentUserId
        }
    }
}

extension SlackContracts2.Conversations.Reply.Replies {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts2.Conversations.Reply.SetPurpose.Ok {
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

extension SlackContracts2.Conversations.Reply.SetPurpose {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts2.Conversations.Reply.SetTopic.Ok {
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

extension SlackContracts2.Conversations.Reply.SetTopic {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts2.Conversations.Reply.Unarchive.Ok {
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

extension SlackContracts2.Conversations.Reply.Unarchive {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
