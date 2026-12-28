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

extension SlackContracts1.Apps.Permissions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Resources: Resources.Interface, Sendable {
        public protocol Interface {
            func list(_ query: SlackContracts1.Apps.Permissions.Resources.Request.ListQuery) async throws(Slack.Failure) -> SlackContracts1.Apps.Permissions.Resources.Reply.List
        }
    }
}

extension SlackContracts1.Apps.Permissions.Resources: HTTP.Interface {}

extension SlackContracts1.Apps.Permissions.Resources.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/apps.permissions.resources.list"
        HTTP.Query.form(SlackContracts1.Apps.Permissions.Resources.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts1.Apps.Permissions.Resources.Reply.List.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts1.Apps.Permissions.Resources.Reply.List.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts1.Apps.Permissions.Resources {
    public enum Request {}
}

extension SlackContracts1.Apps.Permissions.Resources.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var cursor: String?
        public var limit: Int64?

        public init(cursor: String? = nil, limit: Int64? = nil) {
            self.cursor = cursor
            self.limit = limit
        }
    }
}

extension SlackContracts1.Apps.Permissions.Resources {
    public enum Reply {}
}

extension SlackContracts1.Apps.Permissions.Resources.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts1.Apps.Permissions.Resources.Reply.List.Ok
        public var resources: [SlackContracts1.Apps.Permissions.Resources.Reply.List.Resources]
        public var responseMetadata: SlackContracts1.Apps.Permissions.Resources.Reply.List.ResponseMetadata?
        @Rest
        public var additional: [String: JSON]

        public init(
            resources: [SlackContracts1.Apps.Permissions.Resources.Reply.List.Resources],
            responseMetadata: SlackContracts1.Apps.Permissions.Resources.Reply.List.ResponseMetadata? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.resources = resources
            self.responseMetadata = responseMetadata
            self.additional = additional
            self.ok = .`true`
        }

        private init(
            ok: SlackContracts1.Apps.Permissions.Resources.Reply.List.Ok,
            resources: [SlackContracts1.Apps.Permissions.Resources.Reply.List.Resources],
            responseMetadata: SlackContracts1.Apps.Permissions.Resources.Reply.List.ResponseMetadata?,
            additional: [String: JSON]
        ) {
            self.ok = ok
            self.resources = resources
            self.responseMetadata = responseMetadata
            self.additional = additional
        }
    }
}

extension SlackContracts1.Apps.Permissions.Resources.Reply.List.Ok {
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

extension SlackContracts1.Apps.Permissions.Resources.Reply.List {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts1.Apps.Permissions.Resources.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Resources: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: String?

        public init(id: String? = nil, type: String? = nil) {
            self.id = id
            self.type = type
        }
    }
}

extension SlackContracts1.Apps.Permissions.Resources.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseMetadata: Hashable, Sendable, JSON.Coded {
        public var nextCursor: String

        public init(nextCursor: String) {
            self.nextCursor = nextCursor
        }
    }
}
