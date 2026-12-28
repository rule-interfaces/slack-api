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

extension SlackContracts1.Apps {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Permissions: Permissions.Interface, Sendable {
        public protocol Interface {
            var resources: SlackContracts1.Apps.Permissions.Resources { get }
            var scopes: SlackContracts1.Apps.Permissions.Scopes { get }
            var users: SlackContracts1.Apps.Permissions.Users { get }
            func info() async throws(Slack.Failure) -> SlackContracts1.Apps.Permissions.Reply.Info
            func request(_ query: SlackContracts1.Apps.Permissions.RequestValues.RequestQuery) async throws(Slack.Failure) -> SlackContracts1.Apps.Permissions.Reply.Request
        }
    }
}

extension SlackContracts1.Apps.Permissions: HTTP.Interface {}

extension SlackContracts1.Apps.Permissions.Info: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/apps.permissions.info"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts1.Apps.Permissions.Reply.Info.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts1.Apps.Permissions.Reply.Info.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts1.Apps.Permissions.Request: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/apps.permissions.request"
        HTTP.Query.form(SlackContracts1.Apps.Permissions.RequestValues.RequestQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts1.Apps.Permissions.Reply.Request.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts1.Apps.Permissions.Reply.Request.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts1.Apps.Permissions {
    public enum RequestValues {}
}

extension SlackContracts1.Apps.Permissions.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct RequestQuery: Hashable, Sendable, Form.Coded {
        public var scopes: String
        public var triggerId: String

        public init(scopes: String, triggerId: String) {
            self.scopes = scopes
            self.triggerId = triggerId
        }
    }
}

extension SlackContracts1.Apps.Permissions {
    public enum Reply {}
}

extension SlackContracts1.Apps.Permissions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Info: Hashable, Sendable, JSON.Coded {
        public var info: SlackContracts1.Apps.Permissions.Reply.Info.InfoValue
        public let ok: SlackContracts1.Apps.Permissions.Reply.Info.Ok

        public init(info: SlackContracts1.Apps.Permissions.Reply.Info.InfoValue) {
            self.info = info
            self.ok = .`true`
        }

        private init(info: SlackContracts1.Apps.Permissions.Reply.Info.InfoValue, ok: SlackContracts1.Apps.Permissions.Reply.Info.Ok) {
            self.info = info
            self.ok = ok
        }
    }
}

extension SlackContracts1.Apps.Permissions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Request: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts1.Apps.Permissions.Reply.Request.Ok

        public init() {
            self.ok = .`true`
        }

        private init(ok: SlackContracts1.Apps.Permissions.Reply.Request.Ok) {
            self.ok = ok
        }
    }
}

extension SlackContracts1.Apps.Permissions.Reply.Info.InfoValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppHome: Hashable, Sendable, JSON.Coded {
        public var resources: Slack.ObjsResources?
        public var scopes: [String]?

        public init(resources: Slack.ObjsResources? = nil, scopes: [String]? = nil) {
            self.resources = resources
            self.scopes = scopes
        }
    }
}

extension SlackContracts1.Apps.Permissions.Reply.Info.InfoValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Channel: Hashable, Sendable, JSON.Coded {
        public var resources: Slack.ObjsResources?
        public var scopes: [String]?

        public init(resources: Slack.ObjsResources? = nil, scopes: [String]? = nil) {
            self.resources = resources
            self.scopes = scopes
        }
    }
}

extension SlackContracts1.Apps.Permissions.Reply.Info.InfoValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Group: Hashable, Sendable, JSON.Coded {
        public var resources: Slack.ObjsResources?
        public var scopes: [String]?

        public init(resources: Slack.ObjsResources? = nil, scopes: [String]? = nil) {
            self.resources = resources
            self.scopes = scopes
        }
    }
}

extension SlackContracts1.Apps.Permissions.Reply.Info.InfoValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Im: Hashable, Sendable, JSON.Coded {
        public var resources: Slack.ObjsResources?
        public var scopes: [String]?

        public init(resources: Slack.ObjsResources? = nil, scopes: [String]? = nil) {
            self.resources = resources
            self.scopes = scopes
        }
    }
}

extension SlackContracts1.Apps.Permissions.Reply.Info.InfoValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mpim: Hashable, Sendable, JSON.Coded {
        public var resources: Slack.ObjsResources?
        public var scopes: [String]?

        public init(resources: Slack.ObjsResources? = nil, scopes: [String]? = nil) {
            self.resources = resources
            self.scopes = scopes
        }
    }
}

extension SlackContracts1.Apps.Permissions.Reply.Info.InfoValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Team: Hashable, Sendable, JSON.Coded {
        public var resources: Slack.ObjsResources
        public var scopes: [String]

        public init(resources: Slack.ObjsResources, scopes: [String]) {
            self.resources = resources
            self.scopes = scopes
        }
    }
}

extension SlackContracts1.Apps.Permissions.Reply.Info.Ok {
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

extension SlackContracts1.Apps.Permissions.Reply.Info {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InfoValue: Hashable, Sendable, JSON.Coded {
        public var appHome: SlackContracts1.Apps.Permissions.Reply.Info.InfoValue.AppHome
        public var channel: SlackContracts1.Apps.Permissions.Reply.Info.InfoValue.Channel
        public var group: SlackContracts1.Apps.Permissions.Reply.Info.InfoValue.Group
        public var im: SlackContracts1.Apps.Permissions.Reply.Info.InfoValue.Im
        public var mpim: SlackContracts1.Apps.Permissions.Reply.Info.InfoValue.Mpim
        public var team: SlackContracts1.Apps.Permissions.Reply.Info.InfoValue.Team

        public init(
            appHome: SlackContracts1.Apps.Permissions.Reply.Info.InfoValue.AppHome,
            channel: SlackContracts1.Apps.Permissions.Reply.Info.InfoValue.Channel,
            group: SlackContracts1.Apps.Permissions.Reply.Info.InfoValue.Group,
            im: SlackContracts1.Apps.Permissions.Reply.Info.InfoValue.Im,
            mpim: SlackContracts1.Apps.Permissions.Reply.Info.InfoValue.Mpim,
            team: SlackContracts1.Apps.Permissions.Reply.Info.InfoValue.Team
        ) {
            self.appHome = appHome
            self.channel = channel
            self.group = group
            self.im = im
            self.mpim = mpim
            self.team = team
        }
    }
}

extension SlackContracts1.Apps.Permissions.Reply.Info {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts1.Apps.Permissions.Reply.Request.Ok {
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

extension SlackContracts1.Apps.Permissions.Reply.Request {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
