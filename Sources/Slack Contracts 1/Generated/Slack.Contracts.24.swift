public import HTTP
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
    public struct Scopes: Scopes.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Slack.Failure) -> SlackContracts1.Apps.Permissions.Scopes.Reply.List
        }
    }
}

extension SlackContracts1.Apps.Permissions.Scopes: HTTP.Interface {}

extension SlackContracts1.Apps.Permissions.Scopes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/apps.permissions.scopes.list"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts1.Apps.Permissions.Scopes.Reply.List.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts1.Apps.Permissions.Scopes.Reply.List.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts1.Apps.Permissions.Scopes {
    public enum Reply {}
}

extension SlackContracts1.Apps.Permissions.Scopes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts1.Apps.Permissions.Scopes.Reply.List.Ok
        public var scopes: SlackContracts1.Apps.Permissions.Scopes.Reply.List.Scopes
        @Rest
        public var additional: [String: JSON]

        public init(scopes: SlackContracts1.Apps.Permissions.Scopes.Reply.List.Scopes, additional: [String: JSON] = [:]) {
            self.scopes = scopes
            self.additional = additional
            self.ok = .`true`
        }

        private init(ok: SlackContracts1.Apps.Permissions.Scopes.Reply.List.Ok, scopes: SlackContracts1.Apps.Permissions.Scopes.Reply.List.Scopes, additional: [String: JSON]) {
            self.ok = ok
            self.scopes = scopes
            self.additional = additional
        }
    }
}

extension SlackContracts1.Apps.Permissions.Scopes.Reply.List.Ok {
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

extension SlackContracts1.Apps.Permissions.Scopes.Reply.List {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts1.Apps.Permissions.Scopes.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Scopes: Hashable, Sendable, JSON.Coded {
        public var appHome: [String]?
        public var channel: [String]?
        public var group: [String]?
        public var im: [String]?
        public var mpim: [String]?
        public var team: [String]?
        public var user: [String]?
        @Rest
        public var additional: [String: JSON]

        public init(
            appHome: [String]? = nil,
            channel: [String]? = nil,
            group: [String]? = nil,
            im: [String]? = nil,
            mpim: [String]? = nil,
            team: [String]? = nil,
            user: [String]? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.appHome = appHome
            self.channel = channel
            self.group = group
            self.im = im
            self.mpim = mpim
            self.team = team
            self.user = user
            self.additional = additional
        }
    }
}
