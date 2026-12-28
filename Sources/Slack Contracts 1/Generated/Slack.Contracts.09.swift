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

extension SlackContracts1.Admin.InviteRequests {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Approved: Approved.Interface, Sendable {
        public protocol Interface {
            func list(_ query: SlackContracts1.Admin.InviteRequests.Approved.Request.ListQuery) async throws(Slack.Failure) -> SlackContracts1.Admin.InviteRequests.Approved.Reply.List
        }
    }
}

extension SlackContracts1.Admin.InviteRequests.Approved: HTTP.Interface {}

extension SlackContracts1.Admin.InviteRequests.Approved.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/admin.inviteRequests.approved.list"
        HTTP.Query.form(SlackContracts1.Admin.InviteRequests.Approved.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts1.Admin.InviteRequests.Approved.Reply.List.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts1.Admin.InviteRequests.Approved.Reply.List.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts1.Admin.InviteRequests.Approved {
    public enum Request {}
}

extension SlackContracts1.Admin.InviteRequests.Approved.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var teamId: String?
        public var cursor: String?
        public var limit: Int64?

        public init(teamId: String? = nil, cursor: String? = nil, limit: Int64? = nil) {
            self.teamId = teamId
            self.cursor = cursor
            self.limit = limit
        }
    }
}

extension SlackContracts1.Admin.InviteRequests.Approved {
    public enum Reply {}
}

extension SlackContracts1.Admin.InviteRequests.Approved.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts1.Admin.InviteRequests.Approved.Reply.List.Ok
        @Rest
        public var additional: [String: JSON]

        public init(additional: [String: JSON] = [:]) {
            self.additional = additional
            self.ok = .`true`
        }

        private init(ok: SlackContracts1.Admin.InviteRequests.Approved.Reply.List.Ok, additional: [String: JSON]) {
            self.ok = ok
            self.additional = additional
        }
    }
}

extension SlackContracts1.Admin.InviteRequests.Approved.Reply.List.Ok {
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

extension SlackContracts1.Admin.InviteRequests.Approved.Reply.List {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
