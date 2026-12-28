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

extension SlackContracts1.Admin {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Emoji: Emoji.Interface, Sendable {
        public protocol Interface {
            func add(_ request: SlackContracts1.Admin.Emoji.Request.Add) async throws(Slack.Failure) -> SlackContracts1.Admin.Emoji.Reply.Add
            func addAlias(_ request: SlackContracts1.Admin.Emoji.Request.AddAlias) async throws(Slack.Failure) -> SlackContracts1.Admin.Emoji.Reply.AddAlias
            func list(_ query: SlackContracts1.Admin.Emoji.Request.ListQuery) async throws(Slack.Failure) -> SlackContracts1.Admin.Emoji.Reply.List
            func remove(_ request: SlackContracts1.Admin.Emoji.Request.Remove) async throws(Slack.Failure) -> SlackContracts1.Admin.Emoji.Reply.Remove
            func rename(_ request: SlackContracts1.Admin.Emoji.Request.Rename) async throws(Slack.Failure) -> SlackContracts1.Admin.Emoji.Reply.Rename
        }
    }
}

extension SlackContracts1.Admin.Emoji: HTTP.Interface {}

extension SlackContracts1.Admin.Emoji.Add: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/admin.emoji.add"
        HTTP.Body.form(SlackContracts1.Admin.Emoji.Request.Add.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts1.Admin.Emoji.Reply.Add.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts1.Admin.Emoji.Reply.Add.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts1.Admin.Emoji.AddAlias: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/admin.emoji.addAlias"
        HTTP.Body.form(SlackContracts1.Admin.Emoji.Request.AddAlias.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts1.Admin.Emoji.Reply.AddAlias.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts1.Admin.Emoji.Reply.AddAlias.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts1.Admin.Emoji.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/admin.emoji.list"
        HTTP.Query.form(SlackContracts1.Admin.Emoji.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts1.Admin.Emoji.Reply.List.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts1.Admin.Emoji.Reply.List.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts1.Admin.Emoji.Remove: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/admin.emoji.remove"
        HTTP.Body.form(SlackContracts1.Admin.Emoji.Request.Remove.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts1.Admin.Emoji.Reply.Remove.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts1.Admin.Emoji.Reply.Remove.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts1.Admin.Emoji.Rename: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/admin.emoji.rename"
        HTTP.Body.form(SlackContracts1.Admin.Emoji.Request.Rename.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts1.Admin.Emoji.Reply.Rename.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts1.Admin.Emoji.Reply.Rename.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts1.Admin.Emoji {
    public enum Request {}
}

extension SlackContracts1.Admin.Emoji.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Add: Hashable, Sendable, Form.Coded {
        public var name: String
        public var url: String

        public init(name: String, url: String) {
            self.name = name
            self.url = url
        }
    }
}

extension SlackContracts1.Admin.Emoji.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct AddAlias: Hashable, Sendable, Form.Coded {
        public var name: String
        public var aliasFor: String

        public init(name: String, aliasFor: String) {
            self.name = name
            self.aliasFor = aliasFor
        }
    }
}

extension SlackContracts1.Admin.Emoji.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var cursor: String?
        public var limit: Int64?

        public init(cursor: String? = nil, limit: Int64? = nil) {
            self.cursor = cursor
            self.limit = limit
        }
    }
}

extension SlackContracts1.Admin.Emoji.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Remove: Hashable, Sendable, Form.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension SlackContracts1.Admin.Emoji.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Rename: Hashable, Sendable, Form.Coded {
        public var name: String
        public var newName: String

        public init(name: String, newName: String) {
            self.name = name
            self.newName = newName
        }
    }
}

extension SlackContracts1.Admin.Emoji {
    public enum Reply {}
}

extension SlackContracts1.Admin.Emoji.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Add: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts1.Admin.Emoji.Reply.Add.Ok
        @Rest
        public var additional: [String: JSON]

        public init(additional: [String: JSON] = [:]) {
            self.additional = additional
            self.ok = .`true`
        }

        private init(ok: SlackContracts1.Admin.Emoji.Reply.Add.Ok, additional: [String: JSON]) {
            self.ok = ok
            self.additional = additional
        }
    }
}

extension SlackContracts1.Admin.Emoji.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddAlias: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts1.Admin.Emoji.Reply.AddAlias.Ok
        @Rest
        public var additional: [String: JSON]

        public init(additional: [String: JSON] = [:]) {
            self.additional = additional
            self.ok = .`true`
        }

        private init(ok: SlackContracts1.Admin.Emoji.Reply.AddAlias.Ok, additional: [String: JSON]) {
            self.ok = ok
            self.additional = additional
        }
    }
}

extension SlackContracts1.Admin.Emoji.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts1.Admin.Emoji.Reply.List.Ok
        @Rest
        public var additional: [String: JSON]

        public init(additional: [String: JSON] = [:]) {
            self.additional = additional
            self.ok = .`true`
        }

        private init(ok: SlackContracts1.Admin.Emoji.Reply.List.Ok, additional: [String: JSON]) {
            self.ok = ok
            self.additional = additional
        }
    }
}

extension SlackContracts1.Admin.Emoji.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Remove: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts1.Admin.Emoji.Reply.Remove.Ok
        @Rest
        public var additional: [String: JSON]

        public init(additional: [String: JSON] = [:]) {
            self.additional = additional
            self.ok = .`true`
        }

        private init(ok: SlackContracts1.Admin.Emoji.Reply.Remove.Ok, additional: [String: JSON]) {
            self.ok = ok
            self.additional = additional
        }
    }
}

extension SlackContracts1.Admin.Emoji.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rename: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts1.Admin.Emoji.Reply.Rename.Ok
        @Rest
        public var additional: [String: JSON]

        public init(additional: [String: JSON] = [:]) {
            self.additional = additional
            self.ok = .`true`
        }

        private init(ok: SlackContracts1.Admin.Emoji.Reply.Rename.Ok, additional: [String: JSON]) {
            self.ok = ok
            self.additional = additional
        }
    }
}

extension SlackContracts1.Admin.Emoji.Reply.Add.Ok {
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

extension SlackContracts1.Admin.Emoji.Reply.Add {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts1.Admin.Emoji.Reply.AddAlias.Ok {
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

extension SlackContracts1.Admin.Emoji.Reply.AddAlias {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts1.Admin.Emoji.Reply.List.Ok {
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

extension SlackContracts1.Admin.Emoji.Reply.List {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts1.Admin.Emoji.Reply.Remove.Ok {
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

extension SlackContracts1.Admin.Emoji.Reply.Remove {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts1.Admin.Emoji.Reply.Rename.Ok {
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

extension SlackContracts1.Admin.Emoji.Reply.Rename {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
