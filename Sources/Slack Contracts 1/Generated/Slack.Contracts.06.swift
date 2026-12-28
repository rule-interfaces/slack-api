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

extension SlackContracts1.Admin.Conversations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RestrictAccess: RestrictAccess.Interface, Sendable {
        public protocol Interface {
            func addGroup(
                _ request: SlackContracts1.Admin.Conversations.RestrictAccess.Request.AddGroup
            ) async throws(Slack.Failure) -> SlackContracts1.Admin.Conversations.RestrictAccess.Reply.AddGroup
            func listGroups(
                _ query: SlackContracts1.Admin.Conversations.RestrictAccess.Request.ListGroupsQuery
            ) async throws(Slack.Failure) -> SlackContracts1.Admin.Conversations.RestrictAccess.Reply.ListGroups
            func removeGroup(
                _ request: SlackContracts1.Admin.Conversations.RestrictAccess.Request.RemoveGroup
            ) async throws(Slack.Failure) -> SlackContracts1.Admin.Conversations.RestrictAccess.Reply.RemoveGroup
        }
    }
}

extension SlackContracts1.Admin.Conversations.RestrictAccess: HTTP.Interface {}

extension SlackContracts1.Admin.Conversations.RestrictAccess.AddGroup: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/admin.conversations.restrictAccess.addGroup"
        HTTP.Body.form(SlackContracts1.Admin.Conversations.RestrictAccess.Request.AddGroup.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts1.Admin.Conversations.RestrictAccess.Reply.AddGroup.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts1.Admin.Conversations.RestrictAccess.Reply.AddGroup.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts1.Admin.Conversations.RestrictAccess.ListGroups: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/admin.conversations.restrictAccess.listGroups"
        HTTP.Query.form(SlackContracts1.Admin.Conversations.RestrictAccess.Request.ListGroupsQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts1.Admin.Conversations.RestrictAccess.Reply.ListGroups.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts1.Admin.Conversations.RestrictAccess.Reply.ListGroups.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts1.Admin.Conversations.RestrictAccess.RemoveGroup: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/admin.conversations.restrictAccess.removeGroup"
        HTTP.Body.form(SlackContracts1.Admin.Conversations.RestrictAccess.Request.RemoveGroup.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts1.Admin.Conversations.RestrictAccess.Reply.RemoveGroup.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts1.Admin.Conversations.RestrictAccess.Reply.RemoveGroup.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts1.Admin.Conversations.RestrictAccess {
    public enum Request {}
}

extension SlackContracts1.Admin.Conversations.RestrictAccess.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct AddGroup: Hashable, Sendable, Form.Coded {
        public var groupId: String
        public var channelId: String
        public var teamId: String?

        public init(groupId: String, channelId: String, teamId: String? = nil) {
            self.groupId = groupId
            self.channelId = channelId
            self.teamId = teamId
        }
    }
}

extension SlackContracts1.Admin.Conversations.RestrictAccess.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListGroupsQuery: Hashable, Sendable, Form.Coded {
        public var channelId: String
        public var teamId: String?

        public init(channelId: String, teamId: String? = nil) {
            self.channelId = channelId
            self.teamId = teamId
        }
    }
}

extension SlackContracts1.Admin.Conversations.RestrictAccess.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct RemoveGroup: Hashable, Sendable, Form.Coded {
        public var teamId: String
        public var groupId: String
        public var channelId: String

        public init(teamId: String, groupId: String, channelId: String) {
            self.teamId = teamId
            self.groupId = groupId
            self.channelId = channelId
        }
    }
}

extension SlackContracts1.Admin.Conversations.RestrictAccess {
    public enum Reply {}
}

extension SlackContracts1.Admin.Conversations.RestrictAccess.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddGroup: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts1.Admin.Conversations.RestrictAccess.Reply.AddGroup.Ok
        @Rest
        public var additional: [String: JSON]

        public init(additional: [String: JSON] = [:]) {
            self.additional = additional
            self.ok = .`true`
        }

        private init(ok: SlackContracts1.Admin.Conversations.RestrictAccess.Reply.AddGroup.Ok, additional: [String: JSON]) {
            self.ok = ok
            self.additional = additional
        }
    }
}

extension SlackContracts1.Admin.Conversations.RestrictAccess.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListGroups: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts1.Admin.Conversations.RestrictAccess.Reply.ListGroups.Ok
        @Rest
        public var additional: [String: JSON]

        public init(additional: [String: JSON] = [:]) {
            self.additional = additional
            self.ok = .`true`
        }

        private init(ok: SlackContracts1.Admin.Conversations.RestrictAccess.Reply.ListGroups.Ok, additional: [String: JSON]) {
            self.ok = ok
            self.additional = additional
        }
    }
}

extension SlackContracts1.Admin.Conversations.RestrictAccess.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoveGroup: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts1.Admin.Conversations.RestrictAccess.Reply.RemoveGroup.Ok
        @Rest
        public var additional: [String: JSON]

        public init(additional: [String: JSON] = [:]) {
            self.additional = additional
            self.ok = .`true`
        }

        private init(ok: SlackContracts1.Admin.Conversations.RestrictAccess.Reply.RemoveGroup.Ok, additional: [String: JSON]) {
            self.ok = ok
            self.additional = additional
        }
    }
}

extension SlackContracts1.Admin.Conversations.RestrictAccess.Reply.AddGroup.Ok {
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

extension SlackContracts1.Admin.Conversations.RestrictAccess.Reply.AddGroup {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts1.Admin.Conversations.RestrictAccess.Reply.ListGroups.Ok {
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

extension SlackContracts1.Admin.Conversations.RestrictAccess.Reply.ListGroups {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts1.Admin.Conversations.RestrictAccess.Reply.RemoveGroup.Ok {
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

extension SlackContracts1.Admin.Conversations.RestrictAccess.Reply.RemoveGroup {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
