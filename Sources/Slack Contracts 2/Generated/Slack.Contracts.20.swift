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
    public struct Usergroups: Usergroups.Interface, Sendable {
        public protocol Interface {
            var users: SlackContracts2.Usergroups.Users { get }
            func create(_ request: SlackContracts2.Usergroups.Request.Create) async throws(Slack.Failure) -> SlackContracts2.Usergroups.Reply.Create
            func disable(_ request: SlackContracts2.Usergroups.Request.Disable) async throws(Slack.Failure) -> SlackContracts2.Usergroups.Reply.Disable
            func enable(_ request: SlackContracts2.Usergroups.Request.Enable) async throws(Slack.Failure) -> SlackContracts2.Usergroups.Reply.Enable
            func list(_ query: SlackContracts2.Usergroups.Request.ListQuery) async throws(Slack.Failure) -> SlackContracts2.Usergroups.Reply.List
            func update(_ request: SlackContracts2.Usergroups.Request.Update) async throws(Slack.Failure) -> SlackContracts2.Usergroups.Reply.Update
        }
    }
}

extension SlackContracts2.Usergroups: HTTP.Interface {}

extension SlackContracts2.Usergroups.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/usergroups.create"
        HTTP.Body.form(SlackContracts2.Usergroups.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Usergroups.Reply.Create.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Usergroups.Reply.Create.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Usergroups.Disable: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/usergroups.disable"
        HTTP.Body.form(SlackContracts2.Usergroups.Request.Disable.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Usergroups.Reply.Disable.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Usergroups.Reply.Disable.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Usergroups.Enable: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/usergroups.enable"
        HTTP.Body.form(SlackContracts2.Usergroups.Request.Enable.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Usergroups.Reply.Enable.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Usergroups.Reply.Enable.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Usergroups.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/usergroups.list"
        HTTP.Query.form(SlackContracts2.Usergroups.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Usergroups.Reply.List.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Usergroups.Reply.List.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Usergroups.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/usergroups.update"
        HTTP.Body.form(SlackContracts2.Usergroups.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Usergroups.Reply.Update.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Usergroups.Reply.Update.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Usergroups {
    public enum Request {}
}

extension SlackContracts2.Usergroups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var name: String
        public var channels: String?
        public var description: String?
        public var handle: String?
        public var includeCount: Bool?

        public init(name: String, channels: String? = nil, description: String? = nil, handle: String? = nil, includeCount: Bool? = nil) {
            self.name = name
            self.channels = channels
            self.description = description
            self.handle = handle
            self.includeCount = includeCount
        }
    }
}

extension SlackContracts2.Usergroups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Disable: Hashable, Sendable, Form.Coded {
        public var usergroup: String
        public var includeCount: Bool?

        public init(usergroup: String, includeCount: Bool? = nil) {
            self.usergroup = usergroup
            self.includeCount = includeCount
        }
    }
}

extension SlackContracts2.Usergroups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Enable: Hashable, Sendable, Form.Coded {
        public var usergroup: String
        public var includeCount: Bool?

        public init(usergroup: String, includeCount: Bool? = nil) {
            self.usergroup = usergroup
            self.includeCount = includeCount
        }
    }
}

extension SlackContracts2.Usergroups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var includeUsers: Bool?
        public var includeCount: Bool?
        public var includeDisabled: Bool?

        public init(includeUsers: Bool? = nil, includeCount: Bool? = nil, includeDisabled: Bool? = nil) {
            self.includeUsers = includeUsers
            self.includeCount = includeCount
            self.includeDisabled = includeDisabled
        }
    }
}

extension SlackContracts2.Usergroups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        public var usergroup: String
        public var handle: String?
        public var description: String?
        public var channels: String?
        public var includeCount: Bool?
        public var name: String?

        public init(usergroup: String, handle: String? = nil, description: String? = nil, channels: String? = nil, includeCount: Bool? = nil, name: String? = nil) {
            self.usergroup = usergroup
            self.handle = handle
            self.description = description
            self.channels = channels
            self.includeCount = includeCount
            self.name = name
        }
    }
}

extension SlackContracts2.Usergroups {
    public enum Reply {}
}

extension SlackContracts2.Usergroups.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts2.Usergroups.Reply.Create.Ok
        public var usergroup: Slack.ObjsSubteam?

        public init(usergroup: Slack.ObjsSubteam? = nil) {
            self.usergroup = usergroup
            self.ok = .`true`
        }

        private init(ok: SlackContracts2.Usergroups.Reply.Create.Ok, usergroup: Slack.ObjsSubteam?) {
            self.ok = ok
            self.usergroup = usergroup
        }
    }
}

extension SlackContracts2.Usergroups.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Disable: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts2.Usergroups.Reply.Disable.Ok
        public var usergroup: Slack.ObjsSubteam?

        public init(usergroup: Slack.ObjsSubteam? = nil) {
            self.usergroup = usergroup
            self.ok = .`true`
        }

        private init(ok: SlackContracts2.Usergroups.Reply.Disable.Ok, usergroup: Slack.ObjsSubteam?) {
            self.ok = ok
            self.usergroup = usergroup
        }
    }
}

extension SlackContracts2.Usergroups.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Enable: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts2.Usergroups.Reply.Enable.Ok
        public var usergroup: Slack.ObjsSubteam?

        public init(usergroup: Slack.ObjsSubteam? = nil) {
            self.usergroup = usergroup
            self.ok = .`true`
        }

        private init(ok: SlackContracts2.Usergroups.Reply.Enable.Ok, usergroup: Slack.ObjsSubteam?) {
            self.ok = ok
            self.usergroup = usergroup
        }
    }
}

extension SlackContracts2.Usergroups.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts2.Usergroups.Reply.List.Ok
        public var usergroups: [Slack.ObjsSubteam]

        public init(usergroups: [Slack.ObjsSubteam]) {
            self.usergroups = usergroups
            self.ok = .`true`
        }

        private init(ok: SlackContracts2.Usergroups.Reply.List.Ok, usergroups: [Slack.ObjsSubteam]) {
            self.ok = ok
            self.usergroups = usergroups
        }
    }
}

extension SlackContracts2.Usergroups.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts2.Usergroups.Reply.Update.Ok
        public var usergroup: Slack.ObjsSubteam

        public init(usergroup: Slack.ObjsSubteam) {
            self.usergroup = usergroup
            self.ok = .`true`
        }

        private init(ok: SlackContracts2.Usergroups.Reply.Update.Ok, usergroup: Slack.ObjsSubteam) {
            self.ok = ok
            self.usergroup = usergroup
        }
    }
}

extension SlackContracts2.Usergroups.Reply.Create.Ok {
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

extension SlackContracts2.Usergroups.Reply.Create {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts2.Usergroups.Reply.Disable.Ok {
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

extension SlackContracts2.Usergroups.Reply.Disable {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts2.Usergroups.Reply.Enable.Ok {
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

extension SlackContracts2.Usergroups.Reply.Enable {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts2.Usergroups.Reply.List.Ok {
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

extension SlackContracts2.Usergroups.Reply.List {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts2.Usergroups.Reply.Update.Ok {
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

extension SlackContracts2.Usergroups.Reply.Update {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
