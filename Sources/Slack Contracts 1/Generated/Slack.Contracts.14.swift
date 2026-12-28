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

extension SlackContracts1.Admin.Teams {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            func info(_ query: SlackContracts1.Admin.Teams.Settings.Request.InfoQuery) async throws(Slack.Failure) -> SlackContracts1.Admin.Teams.Settings.Reply.Info
            func setDefaultChannels(
                _ request: SlackContracts1.Admin.Teams.Settings.Request.SetDefaultChannels
            ) async throws(Slack.Failure) -> SlackContracts1.Admin.Teams.Settings.Reply.SetDefaultChannels
            func setDescription(_ request: SlackContracts1.Admin.Teams.Settings.Request.SetDescription) async throws(Slack.Failure) -> SlackContracts1.Admin.Teams.Settings.Reply.SetDescription
            func setDiscoverability(
                _ request: SlackContracts1.Admin.Teams.Settings.Request.SetDiscoverability
            ) async throws(Slack.Failure) -> SlackContracts1.Admin.Teams.Settings.Reply.SetDiscoverability
            func setIcon(_ request: SlackContracts1.Admin.Teams.Settings.Request.SetIcon) async throws(Slack.Failure) -> SlackContracts1.Admin.Teams.Settings.Reply.SetIcon
            func setName(_ request: SlackContracts1.Admin.Teams.Settings.Request.SetName) async throws(Slack.Failure) -> SlackContracts1.Admin.Teams.Settings.Reply.SetName
        }
    }
}

extension SlackContracts1.Admin.Teams.Settings: HTTP.Interface {}

extension SlackContracts1.Admin.Teams.Settings.Info: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/admin.teams.settings.info"
        HTTP.Query.form(SlackContracts1.Admin.Teams.Settings.Request.InfoQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts1.Admin.Teams.Settings.Reply.Info.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts1.Admin.Teams.Settings.Reply.Info.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts1.Admin.Teams.Settings.SetDefaultChannels: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/admin.teams.settings.setDefaultChannels"
        HTTP.Body.form(SlackContracts1.Admin.Teams.Settings.Request.SetDefaultChannels.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts1.Admin.Teams.Settings.Reply.SetDefaultChannels.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts1.Admin.Teams.Settings.Reply.SetDefaultChannels.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts1.Admin.Teams.Settings.SetDescription: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/admin.teams.settings.setDescription"
        HTTP.Body.form(SlackContracts1.Admin.Teams.Settings.Request.SetDescription.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts1.Admin.Teams.Settings.Reply.SetDescription.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts1.Admin.Teams.Settings.Reply.SetDescription.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts1.Admin.Teams.Settings.SetDiscoverability: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/admin.teams.settings.setDiscoverability"
        HTTP.Body.form(SlackContracts1.Admin.Teams.Settings.Request.SetDiscoverability.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts1.Admin.Teams.Settings.Reply.SetDiscoverability.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts1.Admin.Teams.Settings.Reply.SetDiscoverability.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts1.Admin.Teams.Settings.SetIcon: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/admin.teams.settings.setIcon"
        HTTP.Body.form(SlackContracts1.Admin.Teams.Settings.Request.SetIcon.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts1.Admin.Teams.Settings.Reply.SetIcon.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts1.Admin.Teams.Settings.Reply.SetIcon.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts1.Admin.Teams.Settings.SetName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/admin.teams.settings.setName"
        HTTP.Body.form(SlackContracts1.Admin.Teams.Settings.Request.SetName.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts1.Admin.Teams.Settings.Reply.SetName.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts1.Admin.Teams.Settings.Reply.SetName.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts1.Admin.Teams.Settings {
    public enum Request {}
}

extension SlackContracts1.Admin.Teams.Settings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct InfoQuery: Hashable, Sendable, Form.Coded {
        public var teamId: String

        public init(teamId: String) {
            self.teamId = teamId
        }
    }
}

extension SlackContracts1.Admin.Teams.Settings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SetDefaultChannels: Hashable, Sendable, Form.Coded {
        public var teamId: String
        public var channelIds: String

        public init(teamId: String, channelIds: String) {
            self.teamId = teamId
            self.channelIds = channelIds
        }
    }
}

extension SlackContracts1.Admin.Teams.Settings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SetDescription: Hashable, Sendable, Form.Coded {
        public var teamId: String
        public var description: String

        public init(teamId: String, description: String) {
            self.teamId = teamId
            self.description = description
        }
    }
}

extension SlackContracts1.Admin.Teams.Settings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SetDiscoverability: Hashable, Sendable, Form.Coded {
        public var teamId: String
        public var discoverability: String

        public init(teamId: String, discoverability: String) {
            self.teamId = teamId
            self.discoverability = discoverability
        }
    }
}

extension SlackContracts1.Admin.Teams.Settings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SetIcon: Hashable, Sendable, Form.Coded {
        public var imageUrl: String
        public var teamId: String

        public init(imageUrl: String, teamId: String) {
            self.imageUrl = imageUrl
            self.teamId = teamId
        }
    }
}

extension SlackContracts1.Admin.Teams.Settings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SetName: Hashable, Sendable, Form.Coded {
        public var teamId: String
        public var name: String

        public init(teamId: String, name: String) {
            self.teamId = teamId
            self.name = name
        }
    }
}

extension SlackContracts1.Admin.Teams.Settings {
    public enum Reply {}
}

extension SlackContracts1.Admin.Teams.Settings.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Info: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts1.Admin.Teams.Settings.Reply.Info.Ok
        @Rest
        public var additional: [String: JSON]

        public init(additional: [String: JSON] = [:]) {
            self.additional = additional
            self.ok = .`true`
        }

        private init(ok: SlackContracts1.Admin.Teams.Settings.Reply.Info.Ok, additional: [String: JSON]) {
            self.ok = ok
            self.additional = additional
        }
    }
}

extension SlackContracts1.Admin.Teams.Settings.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetDefaultChannels: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts1.Admin.Teams.Settings.Reply.SetDefaultChannels.Ok
        @Rest
        public var additional: [String: JSON]

        public init(additional: [String: JSON] = [:]) {
            self.additional = additional
            self.ok = .`true`
        }

        private init(ok: SlackContracts1.Admin.Teams.Settings.Reply.SetDefaultChannels.Ok, additional: [String: JSON]) {
            self.ok = ok
            self.additional = additional
        }
    }
}

extension SlackContracts1.Admin.Teams.Settings.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetDescription: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts1.Admin.Teams.Settings.Reply.SetDescription.Ok
        @Rest
        public var additional: [String: JSON]

        public init(additional: [String: JSON] = [:]) {
            self.additional = additional
            self.ok = .`true`
        }

        private init(ok: SlackContracts1.Admin.Teams.Settings.Reply.SetDescription.Ok, additional: [String: JSON]) {
            self.ok = ok
            self.additional = additional
        }
    }
}

extension SlackContracts1.Admin.Teams.Settings.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetDiscoverability: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts1.Admin.Teams.Settings.Reply.SetDiscoverability.Ok
        @Rest
        public var additional: [String: JSON]

        public init(additional: [String: JSON] = [:]) {
            self.additional = additional
            self.ok = .`true`
        }

        private init(ok: SlackContracts1.Admin.Teams.Settings.Reply.SetDiscoverability.Ok, additional: [String: JSON]) {
            self.ok = ok
            self.additional = additional
        }
    }
}

extension SlackContracts1.Admin.Teams.Settings.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetIcon: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts1.Admin.Teams.Settings.Reply.SetIcon.Ok
        @Rest
        public var additional: [String: JSON]

        public init(additional: [String: JSON] = [:]) {
            self.additional = additional
            self.ok = .`true`
        }

        private init(ok: SlackContracts1.Admin.Teams.Settings.Reply.SetIcon.Ok, additional: [String: JSON]) {
            self.ok = ok
            self.additional = additional
        }
    }
}

extension SlackContracts1.Admin.Teams.Settings.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetName: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts1.Admin.Teams.Settings.Reply.SetName.Ok
        @Rest
        public var additional: [String: JSON]

        public init(additional: [String: JSON] = [:]) {
            self.additional = additional
            self.ok = .`true`
        }

        private init(ok: SlackContracts1.Admin.Teams.Settings.Reply.SetName.Ok, additional: [String: JSON]) {
            self.ok = ok
            self.additional = additional
        }
    }
}

extension SlackContracts1.Admin.Teams.Settings.Reply.Info.Ok {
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

extension SlackContracts1.Admin.Teams.Settings.Reply.Info {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts1.Admin.Teams.Settings.Reply.SetDefaultChannels.Ok {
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

extension SlackContracts1.Admin.Teams.Settings.Reply.SetDefaultChannels {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts1.Admin.Teams.Settings.Reply.SetDescription.Ok {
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

extension SlackContracts1.Admin.Teams.Settings.Reply.SetDescription {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts1.Admin.Teams.Settings.Reply.SetDiscoverability.Ok {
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

extension SlackContracts1.Admin.Teams.Settings.Reply.SetDiscoverability {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts1.Admin.Teams.Settings.Reply.SetIcon.Ok {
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

extension SlackContracts1.Admin.Teams.Settings.Reply.SetIcon {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts1.Admin.Teams.Settings.Reply.SetName.Ok {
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

extension SlackContracts1.Admin.Teams.Settings.Reply.SetName {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
