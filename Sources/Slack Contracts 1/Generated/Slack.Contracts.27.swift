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
    public struct Apps: Apps.Interface, Sendable {
        public protocol Interface {
            var event: SlackContracts1.Apps.Event { get }
            var permissions: SlackContracts1.Apps.Permissions { get }
            func uninstall(_ query: SlackContracts1.Apps.Request.UninstallQuery) async throws(Slack.Failure) -> SlackContracts1.Apps.Reply.Uninstall
        }
    }
}

extension SlackContracts1.Apps: HTTP.Interface {}

extension SlackContracts1.Apps.Uninstall: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/apps.uninstall"
        HTTP.Query.form(SlackContracts1.Apps.Request.UninstallQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts1.Apps.Reply.Uninstall.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts1.Apps.Reply.Uninstall.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts1.Apps {
    public enum Request {}
}

extension SlackContracts1.Apps.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UninstallQuery: Hashable, Sendable, Form.Coded {
        public var clientId: String?
        public var clientSecret: String?

        public init(clientId: String? = nil, clientSecret: String? = nil) {
            self.clientId = clientId
            self.clientSecret = clientSecret
        }
    }
}

extension SlackContracts1.Apps {
    public enum Reply {}
}

extension SlackContracts1.Apps.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Uninstall: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts1.Apps.Reply.Uninstall.Ok

        public init() {
            self.ok = .`true`
        }

        private init(ok: SlackContracts1.Apps.Reply.Uninstall.Ok) {
            self.ok = ok
        }
    }
}

extension SlackContracts1.Apps.Reply.Uninstall.Ok {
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

extension SlackContracts1.Apps.Reply.Uninstall {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
