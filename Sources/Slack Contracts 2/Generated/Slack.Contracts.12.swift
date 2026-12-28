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
    public struct Reactions: Reactions.Interface, Sendable {
        public protocol Interface {
            func add(_ request: SlackContracts2.Reactions.Request.Add) async throws(Slack.Failure) -> SlackContracts2.Reactions.Reply.Add
            func get(_ query: SlackContracts2.Reactions.Request.GetQuery) async throws(Slack.Failure) -> SlackContracts2.Reactions.Reply.Get
            func list(_ query: SlackContracts2.Reactions.Request.ListQuery) async throws(Slack.Failure) -> SlackContracts2.Reactions.Reply.List
            func remove(_ request: SlackContracts2.Reactions.Request.Remove) async throws(Slack.Failure) -> SlackContracts2.Reactions.Reply.Remove
        }
    }
}

extension SlackContracts2.Reactions: HTTP.Interface {}

extension SlackContracts2.Reactions.Add: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/reactions.add"
        HTTP.Body.form(SlackContracts2.Reactions.Request.Add.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Reactions.Reply.Add.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Reactions.Reply.Add.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Reactions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/reactions.get"
        HTTP.Query.form(SlackContracts2.Reactions.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Reactions.Reply.Get.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Reactions.Reply.Get.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Reactions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/reactions.list"
        HTTP.Query.form(SlackContracts2.Reactions.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Reactions.Reply.List.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Reactions.Reply.List.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Reactions.Remove: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/reactions.remove"
        HTTP.Body.form(SlackContracts2.Reactions.Request.Remove.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Reactions.Reply.Remove.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Reactions.Reply.Remove.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Reactions {
    public enum Request {}
}

extension SlackContracts2.Reactions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Add: Hashable, Sendable, Form.Coded {
        public var channel: String
        public var name: String
        public var timestamp: String

        public init(channel: String, name: String, timestamp: String) {
            self.channel = channel
            self.name = name
            self.timestamp = timestamp
        }
    }
}

extension SlackContracts2.Reactions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var channel: String?
        public var file: String?
        public var fileComment: String?
        public var full: Bool?
        public var timestamp: String?

        public init(channel: String? = nil, file: String? = nil, fileComment: String? = nil, full: Bool? = nil, timestamp: String? = nil) {
            self.channel = channel
            self.file = file
            self.fileComment = fileComment
            self.full = full
            self.timestamp = timestamp
        }
    }
}

extension SlackContracts2.Reactions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var user: String?
        public var full: Bool?
        public var count: Int64?
        public var page: Int64?
        public var cursor: String?
        public var limit: Int64?

        public init(user: String? = nil, full: Bool? = nil, count: Int64? = nil, page: Int64? = nil, cursor: String? = nil, limit: Int64? = nil) {
            self.user = user
            self.full = full
            self.count = count
            self.page = page
            self.cursor = cursor
            self.limit = limit
        }
    }
}

extension SlackContracts2.Reactions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Remove: Hashable, Sendable, Form.Coded {
        public var name: String
        public var file: String?
        public var fileComment: String?
        public var channel: String?
        public var timestamp: String?

        public init(name: String, file: String? = nil, fileComment: String? = nil, channel: String? = nil, timestamp: String? = nil) {
            self.name = name
            self.file = file
            self.fileComment = fileComment
            self.channel = channel
            self.timestamp = timestamp
        }
    }
}

extension SlackContracts2.Reactions {
    public enum Reply {}
}

extension SlackContracts2.Reactions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Add: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts2.Reactions.Reply.Add.Ok

        public init() {
            self.ok = .`true`
        }

        private init(ok: SlackContracts2.Reactions.Reply.Add.Ok) {
            self.ok = ok
        }
    }
}

extension SlackContracts2.Reactions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts2.Reactions.Reply.Get.Ok
        public var type: String
        public var channel: String?
        public var message: Slack.ObjsMessage?
        public var file: Slack.ObjsFile?
        public var comment: Slack.ObjsComment?

        @inline(never)
        public init(type: String, channel: String? = nil, message: Slack.ObjsMessage? = nil, file: Slack.ObjsFile? = nil, comment: Slack.ObjsComment? = nil) {
            self.type = type
            self.channel = channel
            self.message = message
            self.file = file
            self.comment = comment
            self.ok = .`true`
        }

        private init(ok: SlackContracts2.Reactions.Reply.Get.Ok, type: String, channel: String?, message: Slack.ObjsMessage?, file: Slack.ObjsFile?, comment: Slack.ObjsComment?) {
            self.ok = ok
            self.type = type
            self.channel = channel
            self.message = message
            self.file = file
            self.comment = comment
        }
    }
}

extension SlackContracts2.Reactions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var items: [SlackContracts2.Reactions.Reply.List.Items]
        public let ok: SlackContracts2.Reactions.Reply.List.Ok
        public var paging: Slack.ObjsPaging?
        public var responseMetadata: Slack.ObjsResponseMetadata?

        public init(items: [SlackContracts2.Reactions.Reply.List.Items], paging: Slack.ObjsPaging? = nil, responseMetadata: Slack.ObjsResponseMetadata? = nil) {
            self.items = items
            self.paging = paging
            self.responseMetadata = responseMetadata
            self.ok = .`true`
        }

        private init(items: [SlackContracts2.Reactions.Reply.List.Items], ok: SlackContracts2.Reactions.Reply.List.Ok, paging: Slack.ObjsPaging?, responseMetadata: Slack.ObjsResponseMetadata?) {
            self.items = items
            self.ok = ok
            self.paging = paging
            self.responseMetadata = responseMetadata
        }
    }
}

extension SlackContracts2.Reactions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Remove: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts2.Reactions.Reply.Remove.Ok

        public init() {
            self.ok = .`true`
        }

        private init(ok: SlackContracts2.Reactions.Reply.Remove.Ok) {
            self.ok = ok
        }
    }
}

extension SlackContracts2.Reactions.Reply.Add.Ok {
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

extension SlackContracts2.Reactions.Reply.Add {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts2.Reactions.Reply.Get.Ok {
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

extension SlackContracts2.Reactions.Reply.Get {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts2.Reactions.Reply.List.Ok {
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

extension SlackContracts2.Reactions.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Items: Hashable, Sendable, JSON.Coded {
        public var channel: String?
        public var message: Slack.ObjsMessage?
        public var type: String?
        public var file: Slack.ObjsFile?
        public var comment: Slack.ObjsComment?

        @inline(never)
        public init(channel: String? = nil, message: Slack.ObjsMessage? = nil, type: String? = nil, file: Slack.ObjsFile? = nil, comment: Slack.ObjsComment? = nil) {
            self.channel = channel
            self.message = message
            self.type = type
            self.file = file
            self.comment = comment
        }
    }
}

extension SlackContracts2.Reactions.Reply.List {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts2.Reactions.Reply.Remove.Ok {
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

extension SlackContracts2.Reactions.Reply.Remove {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
