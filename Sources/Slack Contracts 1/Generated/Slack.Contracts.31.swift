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

extension SlackContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Calls: Calls.Interface, Sendable {
        public protocol Interface {
            var participants: SlackContracts1.Calls.Participants { get }
            func add(_ request: SlackContracts1.Calls.Request.Add) async throws(Slack.Failure) -> SlackContracts1.Calls.Reply.Add
            func end(_ request: SlackContracts1.Calls.Request.End) async throws(Slack.Failure) -> SlackContracts1.Calls.Reply.End
            func info(_ query: SlackContracts1.Calls.Request.InfoQuery) async throws(Slack.Failure) -> SlackContracts1.Calls.Reply.Info
            func update(_ request: SlackContracts1.Calls.Request.Update) async throws(Slack.Failure) -> SlackContracts1.Calls.Reply.Update
        }
    }
}

extension SlackContracts1.Calls: HTTP.Interface {}

extension SlackContracts1.Calls.Add: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/calls.add"
        HTTP.Body.form(SlackContracts1.Calls.Request.Add.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts1.Calls.Reply.Add.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts1.Calls.Reply.Add.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts1.Calls.End: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/calls.end"
        HTTP.Body.form(SlackContracts1.Calls.Request.End.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts1.Calls.Reply.End.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts1.Calls.Reply.End.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts1.Calls.Info: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/calls.info"
        HTTP.Query.form(SlackContracts1.Calls.Request.InfoQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts1.Calls.Reply.Info.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts1.Calls.Reply.Info.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts1.Calls.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/calls.update"
        HTTP.Body.form(SlackContracts1.Calls.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts1.Calls.Reply.Update.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts1.Calls.Reply.Update.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts1.Calls {
    public enum Request {}
}

extension SlackContracts1.Calls.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Add: Hashable, Sendable, Form.Coded {
        public var externalUniqueId: String
        public var joinUrl: String
        public var externalDisplayId: String?
        public var desktopAppJoinUrl: String?
        public var dateStart: Int64?
        public var title: String?
        public var createdBy: String?
        public var users: String?

        public init(
            externalUniqueId: String,
            joinUrl: String,
            externalDisplayId: String? = nil,
            desktopAppJoinUrl: String? = nil,
            dateStart: Int64? = nil,
            title: String? = nil,
            createdBy: String? = nil,
            users: String? = nil
        ) {
            self.externalUniqueId = externalUniqueId
            self.joinUrl = joinUrl
            self.externalDisplayId = externalDisplayId
            self.desktopAppJoinUrl = desktopAppJoinUrl
            self.dateStart = dateStart
            self.title = title
            self.createdBy = createdBy
            self.users = users
        }
    }
}

extension SlackContracts1.Calls.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct End: Hashable, Sendable, Form.Coded {
        public var id: String
        public var duration: Int64?

        public init(id: String, duration: Int64? = nil) {
            self.id = id
            self.duration = duration
        }
    }
}

extension SlackContracts1.Calls.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct InfoQuery: Hashable, Sendable, Form.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension SlackContracts1.Calls.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        public var id: String
        public var title: String?
        public var joinUrl: String?
        public var desktopAppJoinUrl: String?

        public init(id: String, title: String? = nil, joinUrl: String? = nil, desktopAppJoinUrl: String? = nil) {
            self.id = id
            self.title = title
            self.joinUrl = joinUrl
            self.desktopAppJoinUrl = desktopAppJoinUrl
        }
    }
}

extension SlackContracts1.Calls {
    public enum Reply {}
}

extension SlackContracts1.Calls.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Add: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts1.Calls.Reply.Add.Ok
        @Rest
        public var additional: [String: JSON]

        public init(additional: [String: JSON] = [:]) {
            self.additional = additional
            self.ok = .`true`
        }

        private init(ok: SlackContracts1.Calls.Reply.Add.Ok, additional: [String: JSON]) {
            self.ok = ok
            self.additional = additional
        }
    }
}

extension SlackContracts1.Calls.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct End: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts1.Calls.Reply.End.Ok
        @Rest
        public var additional: [String: JSON]

        public init(additional: [String: JSON] = [:]) {
            self.additional = additional
            self.ok = .`true`
        }

        private init(ok: SlackContracts1.Calls.Reply.End.Ok, additional: [String: JSON]) {
            self.ok = ok
            self.additional = additional
        }
    }
}

extension SlackContracts1.Calls.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Info: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts1.Calls.Reply.Info.Ok
        @Rest
        public var additional: [String: JSON]

        public init(additional: [String: JSON] = [:]) {
            self.additional = additional
            self.ok = .`true`
        }

        private init(ok: SlackContracts1.Calls.Reply.Info.Ok, additional: [String: JSON]) {
            self.ok = ok
            self.additional = additional
        }
    }
}

extension SlackContracts1.Calls.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts1.Calls.Reply.Update.Ok
        @Rest
        public var additional: [String: JSON]

        public init(additional: [String: JSON] = [:]) {
            self.additional = additional
            self.ok = .`true`
        }

        private init(ok: SlackContracts1.Calls.Reply.Update.Ok, additional: [String: JSON]) {
            self.ok = ok
            self.additional = additional
        }
    }
}

extension SlackContracts1.Calls.Reply.Add.Ok {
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

extension SlackContracts1.Calls.Reply.Add {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts1.Calls.Reply.End.Ok {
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

extension SlackContracts1.Calls.Reply.End {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts1.Calls.Reply.Info.Ok {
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

extension SlackContracts1.Calls.Reply.Info {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts1.Calls.Reply.Update.Ok {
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

extension SlackContracts1.Calls.Reply.Update {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
