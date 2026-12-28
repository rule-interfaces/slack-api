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
    public struct Stars: Stars.Interface, Sendable {
        public protocol Interface {
            func add(_ request: SlackContracts2.Stars.Request.Add) async throws(Slack.Failure) -> SlackContracts2.Stars.Reply.Add
            func list(_ query: SlackContracts2.Stars.Request.ListQuery) async throws(Slack.Failure) -> SlackContracts2.Stars.Reply.List
            func remove(_ request: SlackContracts2.Stars.Request.Remove) async throws(Slack.Failure) -> SlackContracts2.Stars.Reply.Remove
        }
    }
}

extension SlackContracts2.Stars: HTTP.Interface {}

extension SlackContracts2.Stars.Add: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/stars.add"
        HTTP.Body.form(SlackContracts2.Stars.Request.Add.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Stars.Reply.Add.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Stars.Reply.Add.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Stars.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/stars.list"
        HTTP.Query.form(SlackContracts2.Stars.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Stars.Reply.List.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Stars.Reply.List.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Stars.Remove: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/stars.remove"
        HTTP.Body.form(SlackContracts2.Stars.Request.Remove.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Stars.Reply.Remove.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Stars.Reply.Remove.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Stars {
    public enum Request {}
}

extension SlackContracts2.Stars.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Add: Hashable, Sendable, Form.Coded {
        public var channel: String?
        public var file: String?
        public var fileComment: String?
        public var timestamp: String?

        public init(channel: String? = nil, file: String? = nil, fileComment: String? = nil, timestamp: String? = nil) {
            self.channel = channel
            self.file = file
            self.fileComment = fileComment
            self.timestamp = timestamp
        }
    }
}

extension SlackContracts2.Stars.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var count: String?
        public var page: String?
        public var cursor: String?
        public var limit: Int64?

        public init(count: String? = nil, page: String? = nil, cursor: String? = nil, limit: Int64? = nil) {
            self.count = count
            self.page = page
            self.cursor = cursor
            self.limit = limit
        }
    }
}

extension SlackContracts2.Stars.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Remove: Hashable, Sendable, Form.Coded {
        public var channel: String?
        public var file: String?
        public var fileComment: String?
        public var timestamp: String?

        public init(channel: String? = nil, file: String? = nil, fileComment: String? = nil, timestamp: String? = nil) {
            self.channel = channel
            self.file = file
            self.fileComment = fileComment
            self.timestamp = timestamp
        }
    }
}

extension SlackContracts2.Stars {
    public enum Reply {}
}

extension SlackContracts2.Stars.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Add: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts2.Stars.Reply.Add.Ok

        public init() {
            self.ok = .`true`
        }

        private init(ok: SlackContracts2.Stars.Reply.Add.Ok) {
            self.ok = ok
        }
    }
}

extension SlackContracts2.Stars.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts2.Stars.Reply.List.Ok
        public var items: [SlackContracts2.Stars.Reply.List.Items]?
        public var paging: Slack.ObjsPaging?

        public init(items: [SlackContracts2.Stars.Reply.List.Items]? = nil, paging: Slack.ObjsPaging? = nil) {
            self.items = items
            self.paging = paging
            self.ok = .`true`
        }

        private init(ok: SlackContracts2.Stars.Reply.List.Ok, items: [SlackContracts2.Stars.Reply.List.Items]?, paging: Slack.ObjsPaging?) {
            self.ok = ok
            self.items = items
            self.paging = paging
        }
    }
}

extension SlackContracts2.Stars.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Remove: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts2.Stars.Reply.Remove.Ok

        public init() {
            self.ok = .`true`
        }

        private init(ok: SlackContracts2.Stars.Reply.Remove.Ok) {
            self.ok = ok
        }
    }
}

extension SlackContracts2.Stars.Reply.Add.Ok {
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

extension SlackContracts2.Stars.Reply.Add {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts2.Stars.Reply.List.Ok {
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

extension SlackContracts2.Stars.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Items: Hashable, Sendable, JSON.Coded {
        public var dateCreate: Int64
        public var type: String
        public var channel: JSON?
        public var message: Slack.ObjsMessage?
        public var file: Slack.ObjsFile?
        public var comment: Slack.ObjsComment?

        @inline(never)
        public init(dateCreate: Int64, type: String, channel: JSON? = nil, message: Slack.ObjsMessage? = nil, file: Slack.ObjsFile? = nil, comment: Slack.ObjsComment? = nil) {
            self.dateCreate = dateCreate
            self.type = type
            self.channel = channel
            self.message = message
            self.file = file
            self.comment = comment
        }
    }
}

extension SlackContracts2.Stars.Reply.List {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts2.Stars.Reply.Remove.Ok {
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

extension SlackContracts2.Stars.Reply.Remove {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
