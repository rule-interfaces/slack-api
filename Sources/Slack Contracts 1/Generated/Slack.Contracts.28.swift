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
    public struct Auth: Auth.Interface, Sendable {
        public protocol Interface {
            func revoke(_ query: SlackContracts1.Auth.Request.RevokeQuery) async throws(Slack.Failure) -> SlackContracts1.Auth.Reply.Revoke
            func test() async throws(Slack.Failure) -> SlackContracts1.Auth.Reply.Test
        }
    }
}

extension SlackContracts1.Auth: HTTP.Interface {}

extension SlackContracts1.Auth.Revoke: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/auth.revoke"
        HTTP.Query.form(SlackContracts1.Auth.Request.RevokeQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts1.Auth.Reply.Revoke.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts1.Auth.Reply.Revoke.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts1.Auth.Test: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/auth.test"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts1.Auth.Reply.Test.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts1.Auth.Reply.Test.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts1.Auth {
    public enum Request {}
}

extension SlackContracts1.Auth.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct RevokeQuery: Hashable, Sendable, Form.Coded {
        public var test: Bool?

        public init(test: Bool? = nil) {
            self.test = test
        }
    }
}

extension SlackContracts1.Auth {
    public enum Reply {}
}

extension SlackContracts1.Auth.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Revoke: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts1.Auth.Reply.Revoke.Ok
        public var revoked: Bool

        public init(revoked: Bool) {
            self.revoked = revoked
            self.ok = .`true`
        }

        private init(ok: SlackContracts1.Auth.Reply.Revoke.Ok, revoked: Bool) {
            self.ok = ok
            self.revoked = revoked
        }
    }
}

extension SlackContracts1.Auth.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Test: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts1.Auth.Reply.Test.Ok
        public var team: String
        public var teamId: String
        public var url: String
        public var user: String
        public var userId: String
        public var botId: String?
        public var isEnterpriseInstall: Bool?

        public init(team: String, teamId: String, url: String, user: String, userId: String, botId: String? = nil, isEnterpriseInstall: Bool? = nil) {
            self.team = team
            self.teamId = teamId
            self.url = url
            self.user = user
            self.userId = userId
            self.botId = botId
            self.isEnterpriseInstall = isEnterpriseInstall
            self.ok = .`true`
        }

        private init(ok: SlackContracts1.Auth.Reply.Test.Ok, team: String, teamId: String, url: String, user: String, userId: String, botId: String?, isEnterpriseInstall: Bool?) {
            self.ok = ok
            self.team = team
            self.teamId = teamId
            self.url = url
            self.user = user
            self.userId = userId
            self.botId = botId
            self.isEnterpriseInstall = isEnterpriseInstall
        }
    }
}

extension SlackContracts1.Auth.Reply.Revoke.Ok {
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

extension SlackContracts1.Auth.Reply.Revoke {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts1.Auth.Reply.Test.Ok {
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

extension SlackContracts1.Auth.Reply.Test {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
