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

extension SlackContracts1.Admin.Teams {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Admins: Admins.Interface, Sendable {
        public protocol Interface {
            func list(_ query: SlackContracts1.Admin.Teams.Admins.Request.ListQuery) async throws(Slack.Failure) -> SlackContracts1.Admin.Teams.Admins.Reply.List
        }
    }
}

extension SlackContracts1.Admin.Teams.Admins: HTTP.Interface {}

extension SlackContracts1.Admin.Teams.Admins.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/admin.teams.admins.list"
        HTTP.Query.form(SlackContracts1.Admin.Teams.Admins.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts1.Admin.Teams.Admins.Reply.List.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts1.Admin.Teams.Admins.Reply.List.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts1.Admin.Teams.Admins {
    public enum Request {}
}

extension SlackContracts1.Admin.Teams.Admins.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var teamId: String
        public var limit: Int64?
        public var cursor: String?

        public init(teamId: String, limit: Int64? = nil, cursor: String? = nil) {
            self.teamId = teamId
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension SlackContracts1.Admin.Teams.Admins {
    public enum Reply {}
}

extension SlackContracts1.Admin.Teams.Admins.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts1.Admin.Teams.Admins.Reply.List.Ok
        @Rest
        public var additional: [String: JSON]

        public init(additional: [String: JSON] = [:]) {
            self.additional = additional
            self.ok = .`true`
        }

        private init(ok: SlackContracts1.Admin.Teams.Admins.Reply.List.Ok, additional: [String: JSON]) {
            self.ok = ok
            self.additional = additional
        }
    }
}

extension SlackContracts1.Admin.Teams.Admins.Reply.List.Ok {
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

extension SlackContracts1.Admin.Teams.Admins.Reply.List {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
