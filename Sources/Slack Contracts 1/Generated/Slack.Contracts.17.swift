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

extension SlackContracts1.Admin.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Session: Session.Interface, Sendable {
        public protocol Interface {
            func invalidate(_ request: SlackContracts1.Admin.Users.Session.Request.Invalidate) async throws(Slack.Failure) -> SlackContracts1.Admin.Users.Session.Reply.Invalidate
            func reset(_ request: SlackContracts1.Admin.Users.Session.Request.Reset) async throws(Slack.Failure) -> SlackContracts1.Admin.Users.Session.Reply.Reset
        }
    }
}

extension SlackContracts1.Admin.Users.Session: HTTP.Interface {}

extension SlackContracts1.Admin.Users.Session.Invalidate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/admin.users.session.invalidate"
        HTTP.Body.form(SlackContracts1.Admin.Users.Session.Request.Invalidate.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts1.Admin.Users.Session.Reply.Invalidate.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts1.Admin.Users.Session.Reply.Invalidate.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts1.Admin.Users.Session.Reset: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/admin.users.session.reset"
        HTTP.Body.form(SlackContracts1.Admin.Users.Session.Request.Reset.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts1.Admin.Users.Session.Reply.Reset.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts1.Admin.Users.Session.Reply.Reset.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts1.Admin.Users.Session {
    public enum Request {}
}

extension SlackContracts1.Admin.Users.Session.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Invalidate: Hashable, Sendable, Form.Coded {
        public var teamId: String
        public var sessionId: Int64

        public init(teamId: String, sessionId: Int64) {
            self.teamId = teamId
            self.sessionId = sessionId
        }
    }
}

extension SlackContracts1.Admin.Users.Session.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Reset: Hashable, Sendable, Form.Coded {
        public var userId: String
        public var mobileOnly: Bool?
        public var webOnly: Bool?

        public init(userId: String, mobileOnly: Bool? = nil, webOnly: Bool? = nil) {
            self.userId = userId
            self.mobileOnly = mobileOnly
            self.webOnly = webOnly
        }
    }
}

extension SlackContracts1.Admin.Users.Session {
    public enum Reply {}
}

extension SlackContracts1.Admin.Users.Session.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Invalidate: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts1.Admin.Users.Session.Reply.Invalidate.Ok
        @Rest
        public var additional: [String: JSON]

        public init(additional: [String: JSON] = [:]) {
            self.additional = additional
            self.ok = .`true`
        }

        private init(ok: SlackContracts1.Admin.Users.Session.Reply.Invalidate.Ok, additional: [String: JSON]) {
            self.ok = ok
            self.additional = additional
        }
    }
}

extension SlackContracts1.Admin.Users.Session.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reset: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts1.Admin.Users.Session.Reply.Reset.Ok
        @Rest
        public var additional: [String: JSON]

        public init(additional: [String: JSON] = [:]) {
            self.additional = additional
            self.ok = .`true`
        }

        private init(ok: SlackContracts1.Admin.Users.Session.Reply.Reset.Ok, additional: [String: JSON]) {
            self.ok = ok
            self.additional = additional
        }
    }
}

extension SlackContracts1.Admin.Users.Session.Reply.Invalidate.Ok {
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

extension SlackContracts1.Admin.Users.Session.Reply.Invalidate {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts1.Admin.Users.Session.Reply.Reset.Ok {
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

extension SlackContracts1.Admin.Users.Session.Reply.Reset {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
