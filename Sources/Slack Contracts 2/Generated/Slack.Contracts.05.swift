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

extension SlackContracts2.Files {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Comments: Comments.Interface, Sendable {
        public protocol Interface {
            func delete(_ request: SlackContracts2.Files.Comments.Request.Delete) async throws(Slack.Failure) -> SlackContracts2.Files.Comments.Reply.Delete
        }
    }
}

extension SlackContracts2.Files.Comments: HTTP.Interface {}

extension SlackContracts2.Files.Comments.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/files.comments.delete"
        HTTP.Body.form(SlackContracts2.Files.Comments.Request.Delete.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Files.Comments.Reply.Delete.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Files.Comments.Reply.Delete.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Files.Comments {
    public enum Request {}
}

extension SlackContracts2.Files.Comments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Delete: Hashable, Sendable, Form.Coded {
        public var file: String?
        public var id: String?

        public init(file: String? = nil, id: String? = nil) {
            self.file = file
            self.id = id
        }
    }
}

extension SlackContracts2.Files.Comments {
    public enum Reply {}
}

extension SlackContracts2.Files.Comments.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts2.Files.Comments.Reply.Delete.Ok

        public init() {
            self.ok = .`true`
        }

        private init(ok: SlackContracts2.Files.Comments.Reply.Delete.Ok) {
            self.ok = ok
        }
    }
}

extension SlackContracts2.Files.Comments.Reply.Delete.Ok {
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

extension SlackContracts2.Files.Comments.Reply.Delete {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
