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

extension SlackContracts1.Admin {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            var session: SlackContracts1.Admin.Users.Session { get }
            func assign(_ request: SlackContracts1.Admin.Users.Request.Assign) async throws(Slack.Failure) -> SlackContracts1.Admin.Users.Reply.Assign
            func invite(_ request: SlackContracts1.Admin.Users.Request.Invite) async throws(Slack.Failure) -> SlackContracts1.Admin.Users.Reply.Invite
            func list(_ query: SlackContracts1.Admin.Users.Request.ListQuery) async throws(Slack.Failure) -> SlackContracts1.Admin.Users.Reply.List
            func remove(_ request: SlackContracts1.Admin.Users.Request.Remove) async throws(Slack.Failure) -> SlackContracts1.Admin.Users.Reply.Remove
            func setAdmin(_ request: SlackContracts1.Admin.Users.Request.SetAdmin) async throws(Slack.Failure) -> SlackContracts1.Admin.Users.Reply.SetAdmin
            func setExpiration(_ request: SlackContracts1.Admin.Users.Request.SetExpiration) async throws(Slack.Failure) -> SlackContracts1.Admin.Users.Reply.SetExpiration
            func setOwner(_ request: SlackContracts1.Admin.Users.Request.SetOwner) async throws(Slack.Failure) -> SlackContracts1.Admin.Users.Reply.SetOwner
            func setRegular(_ request: SlackContracts1.Admin.Users.Request.SetRegular) async throws(Slack.Failure) -> SlackContracts1.Admin.Users.Reply.SetRegular
        }
    }
}

extension SlackContracts1.Admin.Users: HTTP.Interface {}

extension SlackContracts1.Admin.Users.Assign: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/admin.users.assign"
        HTTP.Body.form(SlackContracts1.Admin.Users.Request.Assign.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts1.Admin.Users.Reply.Assign.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts1.Admin.Users.Reply.Assign.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts1.Admin.Users.Invite: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/admin.users.invite"
        HTTP.Body.form(SlackContracts1.Admin.Users.Request.Invite.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts1.Admin.Users.Reply.Invite.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts1.Admin.Users.Reply.Invite.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts1.Admin.Users.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/admin.users.list"
        HTTP.Query.form(SlackContracts1.Admin.Users.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts1.Admin.Users.Reply.List.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts1.Admin.Users.Reply.List.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts1.Admin.Users.Remove: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/admin.users.remove"
        HTTP.Body.form(SlackContracts1.Admin.Users.Request.Remove.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts1.Admin.Users.Reply.Remove.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts1.Admin.Users.Reply.Remove.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts1.Admin.Users.SetAdmin: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/admin.users.setAdmin"
        HTTP.Body.form(SlackContracts1.Admin.Users.Request.SetAdmin.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts1.Admin.Users.Reply.SetAdmin.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts1.Admin.Users.Reply.SetAdmin.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts1.Admin.Users.SetExpiration: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/admin.users.setExpiration"
        HTTP.Body.form(SlackContracts1.Admin.Users.Request.SetExpiration.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts1.Admin.Users.Reply.SetExpiration.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts1.Admin.Users.Reply.SetExpiration.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts1.Admin.Users.SetOwner: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/admin.users.setOwner"
        HTTP.Body.form(SlackContracts1.Admin.Users.Request.SetOwner.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts1.Admin.Users.Reply.SetOwner.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts1.Admin.Users.Reply.SetOwner.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts1.Admin.Users.SetRegular: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/admin.users.setRegular"
        HTTP.Body.form(SlackContracts1.Admin.Users.Request.SetRegular.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts1.Admin.Users.Reply.SetRegular.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts1.Admin.Users.Reply.SetRegular.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts1.Admin.Users {
    public enum Request {}
}

extension SlackContracts1.Admin.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Assign: Hashable, Sendable, Form.Coded {
        public var teamId: String
        public var userId: String
        public var isRestricted: Bool?
        public var isUltraRestricted: Bool?
        public var channelIds: String?

        public init(teamId: String, userId: String, isRestricted: Bool? = nil, isUltraRestricted: Bool? = nil, channelIds: String? = nil) {
            self.teamId = teamId
            self.userId = userId
            self.isRestricted = isRestricted
            self.isUltraRestricted = isUltraRestricted
            self.channelIds = channelIds
        }
    }
}

extension SlackContracts1.Admin.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Invite: Hashable, Sendable, Form.Coded {
        public var teamId: String
        public var email: String
        public var channelIds: String
        public var customMessage: String?
        public var realName: String?
        public var resend: Bool?
        public var isRestricted: Bool?
        public var isUltraRestricted: Bool?
        public var guestExpirationTs: String?

        public init(
            teamId: String,
            email: String,
            channelIds: String,
            customMessage: String? = nil,
            realName: String? = nil,
            resend: Bool? = nil,
            isRestricted: Bool? = nil,
            isUltraRestricted: Bool? = nil,
            guestExpirationTs: String? = nil
        ) {
            self.teamId = teamId
            self.email = email
            self.channelIds = channelIds
            self.customMessage = customMessage
            self.realName = realName
            self.resend = resend
            self.isRestricted = isRestricted
            self.isUltraRestricted = isUltraRestricted
            self.guestExpirationTs = guestExpirationTs
        }
    }
}

extension SlackContracts1.Admin.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var teamId: String
        public var cursor: String?
        public var limit: Int64?

        public init(teamId: String, cursor: String? = nil, limit: Int64? = nil) {
            self.teamId = teamId
            self.cursor = cursor
            self.limit = limit
        }
    }
}

extension SlackContracts1.Admin.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Remove: Hashable, Sendable, Form.Coded {
        public var teamId: String
        public var userId: String

        public init(teamId: String, userId: String) {
            self.teamId = teamId
            self.userId = userId
        }
    }
}

extension SlackContracts1.Admin.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SetAdmin: Hashable, Sendable, Form.Coded {
        public var teamId: String
        public var userId: String

        public init(teamId: String, userId: String) {
            self.teamId = teamId
            self.userId = userId
        }
    }
}

extension SlackContracts1.Admin.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SetExpiration: Hashable, Sendable, Form.Coded {
        public var teamId: String
        public var userId: String
        public var expirationTs: Int64

        public init(teamId: String, userId: String, expirationTs: Int64) {
            self.teamId = teamId
            self.userId = userId
            self.expirationTs = expirationTs
        }
    }
}

extension SlackContracts1.Admin.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SetOwner: Hashable, Sendable, Form.Coded {
        public var teamId: String
        public var userId: String

        public init(teamId: String, userId: String) {
            self.teamId = teamId
            self.userId = userId
        }
    }
}

extension SlackContracts1.Admin.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SetRegular: Hashable, Sendable, Form.Coded {
        public var teamId: String
        public var userId: String

        public init(teamId: String, userId: String) {
            self.teamId = teamId
            self.userId = userId
        }
    }
}

extension SlackContracts1.Admin.Users {
    public enum Reply {}
}

extension SlackContracts1.Admin.Users.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Assign: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts1.Admin.Users.Reply.Assign.Ok
        @Rest
        public var additional: [String: JSON]

        public init(additional: [String: JSON] = [:]) {
            self.additional = additional
            self.ok = .`true`
        }

        private init(ok: SlackContracts1.Admin.Users.Reply.Assign.Ok, additional: [String: JSON]) {
            self.ok = ok
            self.additional = additional
        }
    }
}

extension SlackContracts1.Admin.Users.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Invite: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts1.Admin.Users.Reply.Invite.Ok
        @Rest
        public var additional: [String: JSON]

        public init(additional: [String: JSON] = [:]) {
            self.additional = additional
            self.ok = .`true`
        }

        private init(ok: SlackContracts1.Admin.Users.Reply.Invite.Ok, additional: [String: JSON]) {
            self.ok = ok
            self.additional = additional
        }
    }
}

extension SlackContracts1.Admin.Users.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts1.Admin.Users.Reply.List.Ok
        @Rest
        public var additional: [String: JSON]

        public init(additional: [String: JSON] = [:]) {
            self.additional = additional
            self.ok = .`true`
        }

        private init(ok: SlackContracts1.Admin.Users.Reply.List.Ok, additional: [String: JSON]) {
            self.ok = ok
            self.additional = additional
        }
    }
}

extension SlackContracts1.Admin.Users.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Remove: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts1.Admin.Users.Reply.Remove.Ok
        @Rest
        public var additional: [String: JSON]

        public init(additional: [String: JSON] = [:]) {
            self.additional = additional
            self.ok = .`true`
        }

        private init(ok: SlackContracts1.Admin.Users.Reply.Remove.Ok, additional: [String: JSON]) {
            self.ok = ok
            self.additional = additional
        }
    }
}

extension SlackContracts1.Admin.Users.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetAdmin: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts1.Admin.Users.Reply.SetAdmin.Ok
        @Rest
        public var additional: [String: JSON]

        public init(additional: [String: JSON] = [:]) {
            self.additional = additional
            self.ok = .`true`
        }

        private init(ok: SlackContracts1.Admin.Users.Reply.SetAdmin.Ok, additional: [String: JSON]) {
            self.ok = ok
            self.additional = additional
        }
    }
}

extension SlackContracts1.Admin.Users.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetExpiration: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts1.Admin.Users.Reply.SetExpiration.Ok
        @Rest
        public var additional: [String: JSON]

        public init(additional: [String: JSON] = [:]) {
            self.additional = additional
            self.ok = .`true`
        }

        private init(ok: SlackContracts1.Admin.Users.Reply.SetExpiration.Ok, additional: [String: JSON]) {
            self.ok = ok
            self.additional = additional
        }
    }
}

extension SlackContracts1.Admin.Users.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetOwner: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts1.Admin.Users.Reply.SetOwner.Ok
        @Rest
        public var additional: [String: JSON]

        public init(additional: [String: JSON] = [:]) {
            self.additional = additional
            self.ok = .`true`
        }

        private init(ok: SlackContracts1.Admin.Users.Reply.SetOwner.Ok, additional: [String: JSON]) {
            self.ok = ok
            self.additional = additional
        }
    }
}

extension SlackContracts1.Admin.Users.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetRegular: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts1.Admin.Users.Reply.SetRegular.Ok
        @Rest
        public var additional: [String: JSON]

        public init(additional: [String: JSON] = [:]) {
            self.additional = additional
            self.ok = .`true`
        }

        private init(ok: SlackContracts1.Admin.Users.Reply.SetRegular.Ok, additional: [String: JSON]) {
            self.ok = ok
            self.additional = additional
        }
    }
}

extension SlackContracts1.Admin.Users.Reply.Assign.Ok {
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

extension SlackContracts1.Admin.Users.Reply.Assign {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts1.Admin.Users.Reply.Invite.Ok {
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

extension SlackContracts1.Admin.Users.Reply.Invite {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts1.Admin.Users.Reply.List.Ok {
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

extension SlackContracts1.Admin.Users.Reply.List {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts1.Admin.Users.Reply.Remove.Ok {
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

extension SlackContracts1.Admin.Users.Reply.Remove {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts1.Admin.Users.Reply.SetAdmin.Ok {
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

extension SlackContracts1.Admin.Users.Reply.SetAdmin {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts1.Admin.Users.Reply.SetExpiration.Ok {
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

extension SlackContracts1.Admin.Users.Reply.SetExpiration {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts1.Admin.Users.Reply.SetOwner.Ok {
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

extension SlackContracts1.Admin.Users.Reply.SetOwner {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts1.Admin.Users.Reply.SetRegular.Ok {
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

extension SlackContracts1.Admin.Users.Reply.SetRegular {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
