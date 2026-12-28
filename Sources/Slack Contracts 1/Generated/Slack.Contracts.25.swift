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

extension SlackContracts1.Apps.Permissions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            func list(_ query: SlackContracts1.Apps.Permissions.Users.RequestValues.ListQuery) async throws(Slack.Failure) -> SlackContracts1.Apps.Permissions.Users.Reply.List
            func request(_ query: SlackContracts1.Apps.Permissions.Users.RequestValues.RequestQuery) async throws(Slack.Failure) -> SlackContracts1.Apps.Permissions.Users.Reply.Request
        }
    }
}

extension SlackContracts1.Apps.Permissions.Users: HTTP.Interface {}

extension SlackContracts1.Apps.Permissions.Users.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/apps.permissions.users.list"
        HTTP.Query.form(SlackContracts1.Apps.Permissions.Users.RequestValues.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts1.Apps.Permissions.Users.Reply.List.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts1.Apps.Permissions.Users.Reply.List.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts1.Apps.Permissions.Users.Request: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/apps.permissions.users.request"
        HTTP.Query.form(SlackContracts1.Apps.Permissions.Users.RequestValues.RequestQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts1.Apps.Permissions.Users.Reply.Request.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts1.Apps.Permissions.Users.Reply.Request.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts1.Apps.Permissions.Users {
    public enum RequestValues {}
}

extension SlackContracts1.Apps.Permissions.Users.RequestValues {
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

extension SlackContracts1.Apps.Permissions.Users.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct RequestQuery: Hashable, Sendable, Form.Coded {
        public var scopes: String
        public var triggerId: String
        public var user: String

        public init(scopes: String, triggerId: String, user: String) {
            self.scopes = scopes
            self.triggerId = triggerId
            self.user = user
        }
    }
}

extension SlackContracts1.Apps.Permissions.Users {
    public enum Reply {}
}

extension SlackContracts1.Apps.Permissions.Users.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts1.Apps.Permissions.Users.Reply.List.Ok
        @Rest
        public var additional: [String: JSON]

        public init(additional: [String: JSON] = [:]) {
            self.additional = additional
            self.ok = .`true`
        }

        private init(ok: SlackContracts1.Apps.Permissions.Users.Reply.List.Ok, additional: [String: JSON]) {
            self.ok = ok
            self.additional = additional
        }
    }
}

extension SlackContracts1.Apps.Permissions.Users.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Request: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts1.Apps.Permissions.Users.Reply.Request.Ok
        @Rest
        public var additional: [String: JSON]

        public init(additional: [String: JSON] = [:]) {
            self.additional = additional
            self.ok = .`true`
        }

        private init(ok: SlackContracts1.Apps.Permissions.Users.Reply.Request.Ok, additional: [String: JSON]) {
            self.ok = ok
            self.additional = additional
        }
    }
}

extension SlackContracts1.Apps.Permissions.Users.Reply.List.Ok {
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

extension SlackContracts1.Apps.Permissions.Users.Reply.List {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts1.Apps.Permissions.Users.Reply.Request.Ok {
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

extension SlackContracts1.Apps.Permissions.Users.Reply.Request {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
