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
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func messages(_ query: SlackContracts2.Search.Request.MessagesQuery) async throws(Slack.Failure) -> SlackContracts2.Search.Reply.Messages
        }
    }
}

extension SlackContracts2.Search: HTTP.Interface {}

extension SlackContracts2.Search.Messages: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/search.messages"
        HTTP.Query.form(SlackContracts2.Search.Request.MessagesQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Search.Reply.Messages.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Search.Reply.Messages.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Search {
    public enum Request {}
}

extension SlackContracts2.Search.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct MessagesQuery: Hashable, Sendable, Form.Coded {
        public var query: String
        public var count: Int64?
        public var highlight: Bool?
        public var page: Int64?
        public var sort: String?
        public var sortDir: String?

        public init(query: String, count: Int64? = nil, highlight: Bool? = nil, page: Int64? = nil, sort: String? = nil, sortDir: String? = nil) {
            self.query = query
            self.count = count
            self.highlight = highlight
            self.page = page
            self.sort = sort
            self.sortDir = sortDir
        }
    }
}

extension SlackContracts2.Search {
    public enum Reply {}
}

extension SlackContracts2.Search.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts2.Search.Reply.Messages.Ok
        @Rest
        public var additional: [String: JSON]

        public init(additional: [String: JSON] = [:]) {
            self.additional = additional
            self.ok = .`true`
        }

        private init(ok: SlackContracts2.Search.Reply.Messages.Ok, additional: [String: JSON]) {
            self.ok = ok
            self.additional = additional
        }
    }
}

extension SlackContracts2.Search.Reply.Messages.Ok {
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

extension SlackContracts2.Search.Reply.Messages {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
