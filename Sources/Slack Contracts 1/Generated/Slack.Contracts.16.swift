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
    public struct Usergroups: Usergroups.Interface, Sendable {
        public protocol Interface {
            func addChannels(_ request: SlackContracts1.Admin.Usergroups.Request.AddChannels) async throws(Slack.Failure) -> SlackContracts1.Admin.Usergroups.Reply.AddChannels
            func addTeams(_ request: SlackContracts1.Admin.Usergroups.Request.AddTeams) async throws(Slack.Failure) -> SlackContracts1.Admin.Usergroups.Reply.AddTeams
            func listChannels(_ query: SlackContracts1.Admin.Usergroups.Request.ListChannelsQuery) async throws(Slack.Failure) -> SlackContracts1.Admin.Usergroups.Reply.ListChannels
            func removeChannels(_ request: SlackContracts1.Admin.Usergroups.Request.RemoveChannels) async throws(Slack.Failure) -> SlackContracts1.Admin.Usergroups.Reply.RemoveChannels
        }
    }
}

extension SlackContracts1.Admin.Usergroups: HTTP.Interface {}

extension SlackContracts1.Admin.Usergroups.AddChannels: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/admin.usergroups.addChannels"
        HTTP.Body.form(SlackContracts1.Admin.Usergroups.Request.AddChannels.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts1.Admin.Usergroups.Reply.AddChannels.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts1.Admin.Usergroups.Reply.AddChannels.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts1.Admin.Usergroups.AddTeams: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/admin.usergroups.addTeams"
        HTTP.Body.form(SlackContracts1.Admin.Usergroups.Request.AddTeams.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts1.Admin.Usergroups.Reply.AddTeams.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts1.Admin.Usergroups.Reply.AddTeams.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts1.Admin.Usergroups.ListChannels: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/admin.usergroups.listChannels"
        HTTP.Query.form(SlackContracts1.Admin.Usergroups.Request.ListChannelsQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts1.Admin.Usergroups.Reply.ListChannels.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts1.Admin.Usergroups.Reply.ListChannels.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts1.Admin.Usergroups.RemoveChannels: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/admin.usergroups.removeChannels"
        HTTP.Body.form(SlackContracts1.Admin.Usergroups.Request.RemoveChannels.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts1.Admin.Usergroups.Reply.RemoveChannels.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts1.Admin.Usergroups.Reply.RemoveChannels.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts1.Admin.Usergroups {
    public enum Request {}
}

extension SlackContracts1.Admin.Usergroups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct AddChannels: Hashable, Sendable, Form.Coded {
        public var usergroupId: String
        public var channelIds: String
        public var teamId: String?

        public init(usergroupId: String, channelIds: String, teamId: String? = nil) {
            self.usergroupId = usergroupId
            self.channelIds = channelIds
            self.teamId = teamId
        }
    }
}

extension SlackContracts1.Admin.Usergroups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct AddTeams: Hashable, Sendable, Form.Coded {
        public var usergroupId: String
        public var teamIds: String
        public var autoProvision: Bool?

        public init(usergroupId: String, teamIds: String, autoProvision: Bool? = nil) {
            self.usergroupId = usergroupId
            self.teamIds = teamIds
            self.autoProvision = autoProvision
        }
    }
}

extension SlackContracts1.Admin.Usergroups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListChannelsQuery: Hashable, Sendable, Form.Coded {
        public var usergroupId: String
        public var teamId: String?
        public var includeNumMembers: Bool?

        public init(usergroupId: String, teamId: String? = nil, includeNumMembers: Bool? = nil) {
            self.usergroupId = usergroupId
            self.teamId = teamId
            self.includeNumMembers = includeNumMembers
        }
    }
}

extension SlackContracts1.Admin.Usergroups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct RemoveChannels: Hashable, Sendable, Form.Coded {
        public var usergroupId: String
        public var channelIds: String

        public init(usergroupId: String, channelIds: String) {
            self.usergroupId = usergroupId
            self.channelIds = channelIds
        }
    }
}

extension SlackContracts1.Admin.Usergroups {
    public enum Reply {}
}

extension SlackContracts1.Admin.Usergroups.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddChannels: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts1.Admin.Usergroups.Reply.AddChannels.Ok
        @Rest
        public var additional: [String: JSON]

        public init(additional: [String: JSON] = [:]) {
            self.additional = additional
            self.ok = .`true`
        }

        private init(ok: SlackContracts1.Admin.Usergroups.Reply.AddChannels.Ok, additional: [String: JSON]) {
            self.ok = ok
            self.additional = additional
        }
    }
}

extension SlackContracts1.Admin.Usergroups.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddTeams: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts1.Admin.Usergroups.Reply.AddTeams.Ok
        @Rest
        public var additional: [String: JSON]

        public init(additional: [String: JSON] = [:]) {
            self.additional = additional
            self.ok = .`true`
        }

        private init(ok: SlackContracts1.Admin.Usergroups.Reply.AddTeams.Ok, additional: [String: JSON]) {
            self.ok = ok
            self.additional = additional
        }
    }
}

extension SlackContracts1.Admin.Usergroups.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListChannels: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts1.Admin.Usergroups.Reply.ListChannels.Ok
        @Rest
        public var additional: [String: JSON]

        public init(additional: [String: JSON] = [:]) {
            self.additional = additional
            self.ok = .`true`
        }

        private init(ok: SlackContracts1.Admin.Usergroups.Reply.ListChannels.Ok, additional: [String: JSON]) {
            self.ok = ok
            self.additional = additional
        }
    }
}

extension SlackContracts1.Admin.Usergroups.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoveChannels: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts1.Admin.Usergroups.Reply.RemoveChannels.Ok
        @Rest
        public var additional: [String: JSON]

        public init(additional: [String: JSON] = [:]) {
            self.additional = additional
            self.ok = .`true`
        }

        private init(ok: SlackContracts1.Admin.Usergroups.Reply.RemoveChannels.Ok, additional: [String: JSON]) {
            self.ok = ok
            self.additional = additional
        }
    }
}

extension SlackContracts1.Admin.Usergroups.Reply.AddChannels.Ok {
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

extension SlackContracts1.Admin.Usergroups.Reply.AddChannels {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts1.Admin.Usergroups.Reply.AddTeams.Ok {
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

extension SlackContracts1.Admin.Usergroups.Reply.AddTeams {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts1.Admin.Usergroups.Reply.ListChannels.Ok {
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

extension SlackContracts1.Admin.Usergroups.Reply.ListChannels {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts1.Admin.Usergroups.Reply.RemoveChannels.Ok {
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

extension SlackContracts1.Admin.Usergroups.Reply.RemoveChannels {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
