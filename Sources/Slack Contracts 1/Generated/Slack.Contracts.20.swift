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
    public struct Api: Api.Interface, Sendable {
        public protocol Interface {
            func test(_ query: SlackContracts1.Api.Request.TestQuery) async throws(Slack.Failure) -> SlackContracts1.Api.Reply.Test
        }
    }
}

extension SlackContracts1.Api: HTTP.Interface {}

extension SlackContracts1.Api.Test: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/api.test"
        HTTP.Query.form(SlackContracts1.Api.Request.TestQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts1.Api.Reply.Test.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts1.Api.Reply.Test.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts1.Api {
    public enum Request {}
}

extension SlackContracts1.Api.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct TestQuery: Hashable, Sendable, Form.Coded {
        public var error: String?
        public var foo: String?

        public init(error: String? = nil, foo: String? = nil) {
            self.error = error
            self.foo = foo
        }
    }
}

extension SlackContracts1.Api {
    public enum Reply {}
}

extension SlackContracts1.Api.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Test: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts1.Api.Reply.Test.Ok
        @Rest
        public var additional: [String: JSON]

        public init(additional: [String: JSON] = [:]) {
            self.additional = additional
            self.ok = .`true`
        }

        private init(ok: SlackContracts1.Api.Reply.Test.Ok, additional: [String: JSON]) {
            self.ok = ok
            self.additional = additional
        }
    }
}

extension SlackContracts1.Api.Reply.Test.Ok {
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

extension SlackContracts1.Api.Reply.Test {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
