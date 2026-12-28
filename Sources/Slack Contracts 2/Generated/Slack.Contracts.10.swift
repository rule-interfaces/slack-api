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

extension SlackContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Oauth: Oauth.Interface, Sendable {
        public protocol Interface {
            var v2: SlackContracts2.Oauth.V2 { get }
            func access(_ query: SlackContracts2.Oauth.Request.AccessQuery) async throws(Slack.Failure) -> SlackContracts2.Oauth.Reply.Access
            func token(_ query: SlackContracts2.Oauth.Request.TokenQuery) async throws(Slack.Failure) -> SlackContracts2.Oauth.Reply.Token
        }
    }
}

extension SlackContracts2.Oauth: HTTP.Interface {}

extension SlackContracts2.Oauth.Access: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/oauth.access"
        HTTP.Query.form(SlackContracts2.Oauth.Request.AccessQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Oauth.Reply.Access.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Oauth.Reply.Access.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Oauth.Token: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/oauth.token"
        HTTP.Query.form(SlackContracts2.Oauth.Request.TokenQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Oauth.Reply.Token.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Oauth.Reply.Token.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Oauth {
    public enum Request {}
}

extension SlackContracts2.Oauth.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct AccessQuery: Hashable, Sendable, Form.Coded {
        public var clientId: String?
        public var clientSecret: String?
        public var code: String?
        public var redirectUri: String?
        public var singleChannel: Bool?

        public init(clientId: String? = nil, clientSecret: String? = nil, code: String? = nil, redirectUri: String? = nil, singleChannel: Bool? = nil) {
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.code = code
            self.redirectUri = redirectUri
            self.singleChannel = singleChannel
        }
    }
}

extension SlackContracts2.Oauth.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct TokenQuery: Hashable, Sendable, Form.Coded {
        public var clientId: String?
        public var clientSecret: String?
        public var code: String?
        public var redirectUri: String?
        public var singleChannel: Bool?

        public init(clientId: String? = nil, clientSecret: String? = nil, code: String? = nil, redirectUri: String? = nil, singleChannel: Bool? = nil) {
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.code = code
            self.redirectUri = redirectUri
            self.singleChannel = singleChannel
        }
    }
}

extension SlackContracts2.Oauth {
    public enum Reply {}
}

extension SlackContracts2.Oauth.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Access: Hashable, Sendable, JSON.Coded {
        public var ok: Bool?
        @Rest
        public var additional: [String: JSON]

        public init(ok: Bool? = nil, additional: [String: JSON] = [:]) {
            self.ok = ok
            self.additional = additional
        }
    }
}

extension SlackContracts2.Oauth.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Token: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts2.Oauth.Reply.Token.Ok
        @Rest
        public var additional: [String: JSON]

        public init(additional: [String: JSON] = [:]) {
            self.additional = additional
            self.ok = .`true`
        }

        private init(ok: SlackContracts2.Oauth.Reply.Token.Ok, additional: [String: JSON]) {
            self.ok = ok
            self.additional = additional
        }
    }
}

extension SlackContracts2.Oauth.Reply.Token.Ok {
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

extension SlackContracts2.Oauth.Reply.Token {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
