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

extension SlackContracts2.Usergroups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            func list(_ query: SlackContracts2.Usergroups.Users.Request.ListQuery) async throws(Slack.Failure) -> SlackContracts2.Usergroups.Users.Reply.List
            func update(_ request: SlackContracts2.Usergroups.Users.Request.Update) async throws(Slack.Failure) -> SlackContracts2.Usergroups.Users.Reply.Update
        }
    }
}

extension SlackContracts2.Usergroups.Users: HTTP.Interface {}

extension SlackContracts2.Usergroups.Users.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/usergroups.users.list"
        HTTP.Query.form(SlackContracts2.Usergroups.Users.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Usergroups.Users.Reply.List.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Usergroups.Users.Reply.List.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Usergroups.Users.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/usergroups.users.update"
        HTTP.Body.form(SlackContracts2.Usergroups.Users.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Usergroups.Users.Reply.Update.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Usergroups.Users.Reply.Update.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Usergroups.Users {
    public enum Request {}
}

extension SlackContracts2.Usergroups.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var usergroup: String
        public var includeDisabled: Bool?

        public init(usergroup: String, includeDisabled: Bool? = nil) {
            self.usergroup = usergroup
            self.includeDisabled = includeDisabled
        }
    }
}

extension SlackContracts2.Usergroups.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        public var usergroup: String
        public var users: String
        public var includeCount: Bool?

        public init(usergroup: String, users: String, includeCount: Bool? = nil) {
            self.usergroup = usergroup
            self.users = users
            self.includeCount = includeCount
        }
    }
}

extension SlackContracts2.Usergroups.Users {
    public enum Reply {}
}

extension SlackContracts2.Usergroups.Users.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts2.Usergroups.Users.Reply.List.Ok
        public var users: [String]

        public init(users: [String]) {
            self.users = users
            self.ok = .`true`
        }

        private init(ok: SlackContracts2.Usergroups.Users.Reply.List.Ok, users: [String]) {
            self.ok = ok
            self.users = users
        }
    }
}

extension SlackContracts2.Usergroups.Users.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts2.Usergroups.Users.Reply.Update.Ok
        public var usergroup: Slack.ObjsSubteam

        public init(usergroup: Slack.ObjsSubteam) {
            self.usergroup = usergroup
            self.ok = .`true`
        }

        private init(ok: SlackContracts2.Usergroups.Users.Reply.Update.Ok, usergroup: Slack.ObjsSubteam) {
            self.ok = ok
            self.usergroup = usergroup
        }
    }
}

extension SlackContracts2.Usergroups.Users.Reply.List.Ok {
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

extension SlackContracts2.Usergroups.Users.Reply.List {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts2.Usergroups.Users.Reply.Update.Ok {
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

extension SlackContracts2.Usergroups.Users.Reply.Update {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
