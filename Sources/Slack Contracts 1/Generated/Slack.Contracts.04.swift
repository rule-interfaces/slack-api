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
    public struct Apps: Apps.Interface, Sendable {
        public protocol Interface {
            var approved: SlackContracts1.Admin.Apps.Approved { get }
            var requests: SlackContracts1.Admin.Apps.Requests { get }
            var restricted: SlackContracts1.Admin.Apps.Restricted { get }
            func approve(_ request: SlackContracts1.Admin.Apps.Request.Approve) async throws(Slack.Failure) -> SlackContracts1.Admin.Apps.Reply.Approve
            func restrict(_ request: SlackContracts1.Admin.Apps.Request.Restrict) async throws(Slack.Failure) -> SlackContracts1.Admin.Apps.Reply.Restrict
        }
    }
}

extension SlackContracts1.Admin.Apps: HTTP.Interface {}

extension SlackContracts1.Admin.Apps.Approve: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/admin.apps.approve"
        HTTP.Body.form(SlackContracts1.Admin.Apps.Request.Approve.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts1.Admin.Apps.Reply.Approve.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts1.Admin.Apps.Reply.Approve.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts1.Admin.Apps.Restrict: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/admin.apps.restrict"
        HTTP.Body.form(SlackContracts1.Admin.Apps.Request.Restrict.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts1.Admin.Apps.Reply.Restrict.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts1.Admin.Apps.Reply.Restrict.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts1.Admin.Apps {
    public enum Request {}
}

extension SlackContracts1.Admin.Apps.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Approve: Hashable, Sendable, Form.Coded {
        public var appId: String?
        public var requestId: String?
        public var teamId: String?

        public init(appId: String? = nil, requestId: String? = nil, teamId: String? = nil) {
            self.appId = appId
            self.requestId = requestId
            self.teamId = teamId
        }
    }
}

extension SlackContracts1.Admin.Apps.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Restrict: Hashable, Sendable, Form.Coded {
        public var appId: String?
        public var requestId: String?
        public var teamId: String?

        public init(appId: String? = nil, requestId: String? = nil, teamId: String? = nil) {
            self.appId = appId
            self.requestId = requestId
            self.teamId = teamId
        }
    }
}

extension SlackContracts1.Admin.Apps {
    public enum Reply {}
}

extension SlackContracts1.Admin.Apps.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Approve: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts1.Admin.Apps.Reply.Approve.Ok
        @Rest
        public var additional: [String: JSON]

        public init(additional: [String: JSON] = [:]) {
            self.additional = additional
            self.ok = .`true`
        }

        private init(ok: SlackContracts1.Admin.Apps.Reply.Approve.Ok, additional: [String: JSON]) {
            self.ok = ok
            self.additional = additional
        }
    }
}

extension SlackContracts1.Admin.Apps.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Restrict: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts1.Admin.Apps.Reply.Restrict.Ok
        @Rest
        public var additional: [String: JSON]

        public init(additional: [String: JSON] = [:]) {
            self.additional = additional
            self.ok = .`true`
        }

        private init(ok: SlackContracts1.Admin.Apps.Reply.Restrict.Ok, additional: [String: JSON]) {
            self.ok = ok
            self.additional = additional
        }
    }
}

extension SlackContracts1.Admin.Apps.Reply.Approve.Ok {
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

extension SlackContracts1.Admin.Apps.Reply.Approve {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts1.Admin.Apps.Reply.Restrict.Ok {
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

extension SlackContracts1.Admin.Apps.Reply.Restrict {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
