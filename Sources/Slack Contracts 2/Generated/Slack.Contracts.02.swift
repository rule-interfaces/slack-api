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
    public struct Dialog: Dialog.Interface, Sendable {
        public protocol Interface {
            func open(_ query: SlackContracts2.Dialog.Request.OpenQuery) async throws(Slack.Failure) -> SlackContracts2.Dialog.Reply.Open
        }
    }
}

extension SlackContracts2.Dialog: HTTP.Interface {}

extension SlackContracts2.Dialog.Open: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/dialog.open"
        HTTP.Query.form(SlackContracts2.Dialog.Request.OpenQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Dialog.Reply.Open.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Dialog.Reply.Open.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Dialog {
    public enum Request {}
}

extension SlackContracts2.Dialog.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct OpenQuery: Hashable, Sendable, Form.Coded {
        public var dialog: String
        public var triggerId: String

        public init(dialog: String, triggerId: String) {
            self.dialog = dialog
            self.triggerId = triggerId
        }
    }
}

extension SlackContracts2.Dialog {
    public enum Reply {}
}

extension SlackContracts2.Dialog.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Open: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts2.Dialog.Reply.Open.Ok

        public init() {
            self.ok = .`true`
        }

        private init(ok: SlackContracts2.Dialog.Reply.Open.Ok) {
            self.ok = ok
        }
    }
}

extension SlackContracts2.Dialog.Reply.Open.Ok {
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

extension SlackContracts2.Dialog.Reply.Open {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
