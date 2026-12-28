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
    public struct Pins: Pins.Interface, Sendable {
        public protocol Interface {
            func add(_ request: SlackContracts2.Pins.Request.Add) async throws(Slack.Failure) -> SlackContracts2.Pins.Reply.Add
            func list(_ query: SlackContracts2.Pins.Request.ListQuery) async throws(Slack.Failure) -> SlackContracts2.Pins.Reply.List
            func remove(_ request: SlackContracts2.Pins.Request.Remove) async throws(Slack.Failure) -> SlackContracts2.Pins.Reply.Remove
        }
    }
}

extension SlackContracts2.Pins: HTTP.Interface {}

extension SlackContracts2.Pins.Add: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/pins.add"
        HTTP.Body.form(SlackContracts2.Pins.Request.Add.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Pins.Reply.Add.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Pins.Reply.Add.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Pins.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/pins.list"
        HTTP.Query.form(SlackContracts2.Pins.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Pins.Reply.List.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Pins.Reply.List.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Pins.Remove: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/pins.remove"
        HTTP.Body.form(SlackContracts2.Pins.Request.Remove.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Pins.Reply.Remove.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Pins.Reply.Remove.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Pins {
    public enum Request {}
}

extension SlackContracts2.Pins.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Add: Hashable, Sendable, Form.Coded {
        public var channel: String
        public var timestamp: String?

        public init(channel: String, timestamp: String? = nil) {
            self.channel = channel
            self.timestamp = timestamp
        }
    }
}

extension SlackContracts2.Pins.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var channel: String

        public init(channel: String) {
            self.channel = channel
        }
    }
}

extension SlackContracts2.Pins.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Remove: Hashable, Sendable, Form.Coded {
        public var channel: String
        public var timestamp: String?

        public init(channel: String, timestamp: String? = nil) {
            self.channel = channel
            self.timestamp = timestamp
        }
    }
}

extension SlackContracts2.Pins {
    public enum Reply {}
}

extension SlackContracts2.Pins.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Add: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts2.Pins.Reply.Add.Ok

        public init() {
            self.ok = .`true`
        }

        private init(ok: SlackContracts2.Pins.Reply.Add.Ok) {
            self.ok = ok
        }
    }
}

extension SlackContracts2.Pins.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts2.Pins.Reply.List.Ok
        public var items: [SlackContracts2.Pins.Reply.List.Items]?
        public var count: Int64?

        public init(items: [SlackContracts2.Pins.Reply.List.Items]? = nil, count: Int64? = nil) {
            self.items = items
            self.count = count
            self.ok = .`true`
        }

        private init(ok: SlackContracts2.Pins.Reply.List.Ok, items: [SlackContracts2.Pins.Reply.List.Items]?, count: Int64?) {
            self.ok = ok
            self.items = items
            self.count = count
        }
    }
}

extension SlackContracts2.Pins.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Remove: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts2.Pins.Reply.Remove.Ok

        public init() {
            self.ok = .`true`
        }

        private init(ok: SlackContracts2.Pins.Reply.Remove.Ok) {
            self.ok = ok
        }
    }
}

extension SlackContracts2.Pins.Reply.Add.Ok {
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

extension SlackContracts2.Pins.Reply.Add {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts2.Pins.Reply.List.Ok {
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

extension SlackContracts2.Pins.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Items: Hashable, Sendable, JSON.Coded {
        public var created: Int64?
        public var createdBy: String?
        public var file: Slack.ObjsFile?
        public var type: String?
        public var channel: String?
        public var message: Slack.ObjsMessage?

        @inline(never)
        public init(created: Int64? = nil, createdBy: String? = nil, file: Slack.ObjsFile? = nil, type: String? = nil, channel: String? = nil, message: Slack.ObjsMessage? = nil) {
            self.created = created
            self.createdBy = createdBy
            self.file = file
            self.type = type
            self.channel = channel
            self.message = message
        }
    }
}

extension SlackContracts2.Pins.Reply.List {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts2.Pins.Reply.Remove.Ok {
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

extension SlackContracts2.Pins.Reply.Remove {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
