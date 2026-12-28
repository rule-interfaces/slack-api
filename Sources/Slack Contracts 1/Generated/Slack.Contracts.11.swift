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
    public struct InviteRequests: InviteRequests.Interface, Sendable {
        public protocol Interface {
            var approved: SlackContracts1.Admin.InviteRequests.Approved { get }
            var denied: SlackContracts1.Admin.InviteRequests.Denied { get }
            func approve(_ request: SlackContracts1.Admin.InviteRequests.Request.Approve) async throws(Slack.Failure) -> SlackContracts1.Admin.InviteRequests.Reply.Approve
            func deny(_ request: SlackContracts1.Admin.InviteRequests.Request.Deny) async throws(Slack.Failure) -> SlackContracts1.Admin.InviteRequests.Reply.Deny
            func list(_ query: SlackContracts1.Admin.InviteRequests.Request.ListQuery) async throws(Slack.Failure) -> SlackContracts1.Admin.InviteRequests.Reply.List
        }
    }
}

extension SlackContracts1.Admin.InviteRequests: HTTP.Interface {}

extension SlackContracts1.Admin.InviteRequests.Approve: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/admin.inviteRequests.approve"
        HTTP.Body.form(SlackContracts1.Admin.InviteRequests.Request.Approve.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts1.Admin.InviteRequests.Reply.Approve.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts1.Admin.InviteRequests.Reply.Approve.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts1.Admin.InviteRequests.Deny: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/admin.inviteRequests.deny"
        HTTP.Body.form(SlackContracts1.Admin.InviteRequests.Request.Deny.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts1.Admin.InviteRequests.Reply.Deny.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts1.Admin.InviteRequests.Reply.Deny.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts1.Admin.InviteRequests.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/admin.inviteRequests.list"
        HTTP.Query.form(SlackContracts1.Admin.InviteRequests.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts1.Admin.InviteRequests.Reply.List.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts1.Admin.InviteRequests.Reply.List.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts1.Admin.InviteRequests {
    public enum Request {}
}

extension SlackContracts1.Admin.InviteRequests.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Approve: Hashable, Sendable, Form.Coded {
        public var inviteRequestId: String
        public var teamId: String?

        public init(inviteRequestId: String, teamId: String? = nil) {
            self.inviteRequestId = inviteRequestId
            self.teamId = teamId
        }
    }
}

extension SlackContracts1.Admin.InviteRequests.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Deny: Hashable, Sendable, Form.Coded {
        public var inviteRequestId: String
        public var teamId: String?

        public init(inviteRequestId: String, teamId: String? = nil) {
            self.inviteRequestId = inviteRequestId
            self.teamId = teamId
        }
    }
}

extension SlackContracts1.Admin.InviteRequests.Request {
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

extension SlackContracts1.Admin.InviteRequests {
    public enum Reply {}
}

extension SlackContracts1.Admin.InviteRequests.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Approve: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts1.Admin.InviteRequests.Reply.Approve.Ok
        @Rest
        public var additional: [String: JSON]

        public init(additional: [String: JSON] = [:]) {
            self.additional = additional
            self.ok = .`true`
        }

        private init(ok: SlackContracts1.Admin.InviteRequests.Reply.Approve.Ok, additional: [String: JSON]) {
            self.ok = ok
            self.additional = additional
        }
    }
}

extension SlackContracts1.Admin.InviteRequests.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Deny: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts1.Admin.InviteRequests.Reply.Deny.Ok
        @Rest
        public var additional: [String: JSON]

        public init(additional: [String: JSON] = [:]) {
            self.additional = additional
            self.ok = .`true`
        }

        private init(ok: SlackContracts1.Admin.InviteRequests.Reply.Deny.Ok, additional: [String: JSON]) {
            self.ok = ok
            self.additional = additional
        }
    }
}

extension SlackContracts1.Admin.InviteRequests.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts1.Admin.InviteRequests.Reply.List.Ok
        @Rest
        public var additional: [String: JSON]

        public init(additional: [String: JSON] = [:]) {
            self.additional = additional
            self.ok = .`true`
        }

        private init(ok: SlackContracts1.Admin.InviteRequests.Reply.List.Ok, additional: [String: JSON]) {
            self.ok = ok
            self.additional = additional
        }
    }
}

extension SlackContracts1.Admin.InviteRequests.Reply.Approve.Ok {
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

extension SlackContracts1.Admin.InviteRequests.Reply.Approve {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts1.Admin.InviteRequests.Reply.Deny.Ok {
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

extension SlackContracts1.Admin.InviteRequests.Reply.Deny {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts1.Admin.InviteRequests.Reply.List.Ok {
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

extension SlackContracts1.Admin.InviteRequests.Reply.List {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
