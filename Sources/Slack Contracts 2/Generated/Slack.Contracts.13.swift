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
    public struct Reminders: Reminders.Interface, Sendable {
        public protocol Interface {
            func add(_ request: SlackContracts2.Reminders.Request.Add) async throws(Slack.Failure) -> SlackContracts2.Reminders.Reply.Add
            func complete(_ request: SlackContracts2.Reminders.Request.Complete) async throws(Slack.Failure) -> SlackContracts2.Reminders.Reply.Complete
            func delete(_ request: SlackContracts2.Reminders.Request.Delete) async throws(Slack.Failure) -> SlackContracts2.Reminders.Reply.Delete
            func info(_ query: SlackContracts2.Reminders.Request.InfoQuery) async throws(Slack.Failure) -> SlackContracts2.Reminders.Reply.Info
            func list() async throws(Slack.Failure) -> SlackContracts2.Reminders.Reply.List
        }
    }
}

extension SlackContracts2.Reminders: HTTP.Interface {}

extension SlackContracts2.Reminders.Add: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/reminders.add"
        HTTP.Body.form(SlackContracts2.Reminders.Request.Add.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Reminders.Reply.Add.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Reminders.Reply.Add.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Reminders.Complete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/reminders.complete"
        HTTP.Body.form(SlackContracts2.Reminders.Request.Complete.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Reminders.Reply.Complete.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Reminders.Reply.Complete.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Reminders.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/reminders.delete"
        HTTP.Body.form(SlackContracts2.Reminders.Request.Delete.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Reminders.Reply.Delete.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Reminders.Reply.Delete.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Reminders.Info: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/reminders.info"
        HTTP.Query.form(SlackContracts2.Reminders.Request.InfoQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Reminders.Reply.Info.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Reminders.Reply.Info.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Reminders.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/reminders.list"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Reminders.Reply.List.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Reminders.Reply.List.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Reminders {
    public enum Request {}
}

extension SlackContracts2.Reminders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Add: Hashable, Sendable, Form.Coded {
        public var text: String
        public var time: String
        public var user: String?

        public init(text: String, time: String, user: String? = nil) {
            self.text = text
            self.time = time
            self.user = user
        }
    }
}

extension SlackContracts2.Reminders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Complete: Hashable, Sendable, Form.Coded {
        public var reminder: String?

        public init(reminder: String? = nil) {
            self.reminder = reminder
        }
    }
}

extension SlackContracts2.Reminders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Delete: Hashable, Sendable, Form.Coded {
        public var reminder: String?

        public init(reminder: String? = nil) {
            self.reminder = reminder
        }
    }
}

extension SlackContracts2.Reminders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct InfoQuery: Hashable, Sendable, Form.Coded {
        public var reminder: String?

        public init(reminder: String? = nil) {
            self.reminder = reminder
        }
    }
}

extension SlackContracts2.Reminders {
    public enum Reply {}
}

extension SlackContracts2.Reminders.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Add: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts2.Reminders.Reply.Add.Ok
        public var reminder: Slack.ObjsReminder?

        public init(reminder: Slack.ObjsReminder? = nil) {
            self.reminder = reminder
            self.ok = .`true`
        }

        private init(ok: SlackContracts2.Reminders.Reply.Add.Ok, reminder: Slack.ObjsReminder?) {
            self.ok = ok
            self.reminder = reminder
        }
    }
}

extension SlackContracts2.Reminders.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Complete: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts2.Reminders.Reply.Complete.Ok

        public init() {
            self.ok = .`true`
        }

        private init(ok: SlackContracts2.Reminders.Reply.Complete.Ok) {
            self.ok = ok
        }
    }
}

extension SlackContracts2.Reminders.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts2.Reminders.Reply.Delete.Ok

        public init() {
            self.ok = .`true`
        }

        private init(ok: SlackContracts2.Reminders.Reply.Delete.Ok) {
            self.ok = ok
        }
    }
}

extension SlackContracts2.Reminders.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Info: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts2.Reminders.Reply.Info.Ok
        public var reminder: Slack.ObjsReminder?

        public init(reminder: Slack.ObjsReminder? = nil) {
            self.reminder = reminder
            self.ok = .`true`
        }

        private init(ok: SlackContracts2.Reminders.Reply.Info.Ok, reminder: Slack.ObjsReminder?) {
            self.ok = ok
            self.reminder = reminder
        }
    }
}

extension SlackContracts2.Reminders.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts2.Reminders.Reply.List.Ok
        public var reminders: [Slack.ObjsReminder]?

        public init(reminders: [Slack.ObjsReminder]? = nil) {
            self.reminders = reminders
            self.ok = .`true`
        }

        private init(ok: SlackContracts2.Reminders.Reply.List.Ok, reminders: [Slack.ObjsReminder]?) {
            self.ok = ok
            self.reminders = reminders
        }
    }
}

extension SlackContracts2.Reminders.Reply.Add.Ok {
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

extension SlackContracts2.Reminders.Reply.Add {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts2.Reminders.Reply.Complete.Ok {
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

extension SlackContracts2.Reminders.Reply.Complete {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts2.Reminders.Reply.Delete.Ok {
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

extension SlackContracts2.Reminders.Reply.Delete {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts2.Reminders.Reply.Info.Ok {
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

extension SlackContracts2.Reminders.Reply.Info {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts2.Reminders.Reply.List.Ok {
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

extension SlackContracts2.Reminders.Reply.List {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
