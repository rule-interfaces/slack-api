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

extension SlackContracts2.Oauth {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V2: V2.Interface, Sendable {
        public protocol Interface {
            func access(_ query: SlackContracts2.Oauth.V2.Request.AccessQuery) async throws(Slack.Failure) -> SlackContracts2.Oauth.V2.Reply.Access
        }
    }
}

extension SlackContracts2.Oauth.V2: HTTP.Interface {}

extension SlackContracts2.Oauth.V2.Access: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/oauth.v2.access"
        HTTP.Query.form(SlackContracts2.Oauth.V2.Request.AccessQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Oauth.V2.Reply.Access.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Oauth.V2.Reply.Access.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Oauth.V2 {
    public enum Request {}
}

extension SlackContracts2.Oauth.V2.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct AccessQuery: Hashable, Sendable, Form.Coded {
        public var code: String
        public var clientId: String?
        public var clientSecret: String?
        public var redirectUri: String?

        public init(code: String, clientId: String? = nil, clientSecret: String? = nil, redirectUri: String? = nil) {
            self.code = code
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.redirectUri = redirectUri
        }
    }
}

extension SlackContracts2.Oauth.V2 {
    public enum Reply {}
}

extension SlackContracts2.Oauth.V2.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Access: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts2.Oauth.V2.Reply.Access.Ok
        @Rest
        public var additional: [String: JSON]

        public init(additional: [String: JSON] = [:]) {
            self.additional = additional
            self.ok = .`true`
        }

        private init(ok: SlackContracts2.Oauth.V2.Reply.Access.Ok, additional: [String: JSON]) {
            self.ok = ok
            self.additional = additional
        }
    }
}

extension SlackContracts2.Oauth.V2.Reply.Access.Ok {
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

extension SlackContracts2.Oauth.V2.Reply.Access {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
