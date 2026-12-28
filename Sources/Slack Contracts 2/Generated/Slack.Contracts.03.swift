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
    public struct Dnd: Dnd.Interface, Sendable {
        public protocol Interface {
            func endDnd() async throws(Slack.Failure) -> SlackContracts2.Dnd.Reply.EndDnd
            func endSnooze() async throws(Slack.Failure) -> SlackContracts2.Dnd.Reply.EndSnooze
            func info(_ query: SlackContracts2.Dnd.Request.InfoQuery) async throws(Slack.Failure) -> SlackContracts2.Dnd.Reply.Info
            func setSnooze(_ request: SlackContracts2.Dnd.Request.SetSnooze) async throws(Slack.Failure) -> SlackContracts2.Dnd.Reply.SetSnooze
            func teamInfo(_ query: SlackContracts2.Dnd.Request.TeamInfoQuery) async throws(Slack.Failure) -> SlackContracts2.Dnd.Reply.TeamInfo
        }
    }
}

extension SlackContracts2.Dnd: HTTP.Interface {}

extension SlackContracts2.Dnd.EndDnd: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/dnd.endDnd"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Dnd.Reply.EndDnd.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Dnd.Reply.EndDnd.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Dnd.EndSnooze: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/dnd.endSnooze"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Dnd.Reply.EndSnooze.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Dnd.Reply.EndSnooze.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Dnd.Info: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/dnd.info"
        HTTP.Query.form(SlackContracts2.Dnd.Request.InfoQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Dnd.Reply.Info.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Dnd.Reply.Info.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Dnd.SetSnooze: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/dnd.setSnooze"
        HTTP.Body.form(SlackContracts2.Dnd.Request.SetSnooze.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Dnd.Reply.SetSnooze.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Dnd.Reply.SetSnooze.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Dnd.TeamInfo: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/dnd.teamInfo"
        HTTP.Query.form(SlackContracts2.Dnd.Request.TeamInfoQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Dnd.Reply.TeamInfo.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Dnd.Reply.TeamInfo.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Dnd {
    public enum Request {}
}

extension SlackContracts2.Dnd.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct InfoQuery: Hashable, Sendable, Form.Coded {
        public var user: String?

        public init(user: String? = nil) {
            self.user = user
        }
    }
}

extension SlackContracts2.Dnd.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SetSnooze: Hashable, Sendable, Form.Coded {
        public var numMinutes: String

        public init(numMinutes: String) {
            self.numMinutes = numMinutes
        }
    }
}

extension SlackContracts2.Dnd.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct TeamInfoQuery: Hashable, Sendable, Form.Coded {
        public var users: String?

        public init(users: String? = nil) {
            self.users = users
        }
    }
}

extension SlackContracts2.Dnd {
    public enum Reply {}
}

extension SlackContracts2.Dnd.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EndDnd: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts2.Dnd.Reply.EndDnd.Ok

        public init() {
            self.ok = .`true`
        }

        private init(ok: SlackContracts2.Dnd.Reply.EndDnd.Ok) {
            self.ok = ok
        }
    }
}

extension SlackContracts2.Dnd.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EndSnooze: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts2.Dnd.Reply.EndSnooze.Ok
        public var dndEnabled: Bool?
        public var nextDndEndTs: Int64?
        public var nextDndStartTs: Int64?
        public var snoozeEnabled: Bool?

        public init(dndEnabled: Bool? = nil, nextDndEndTs: Int64? = nil, nextDndStartTs: Int64? = nil, snoozeEnabled: Bool? = nil) {
            self.dndEnabled = dndEnabled
            self.nextDndEndTs = nextDndEndTs
            self.nextDndStartTs = nextDndStartTs
            self.snoozeEnabled = snoozeEnabled
            self.ok = .`true`
        }

        private init(ok: SlackContracts2.Dnd.Reply.EndSnooze.Ok, dndEnabled: Bool?, nextDndEndTs: Int64?, nextDndStartTs: Int64?, snoozeEnabled: Bool?) {
            self.ok = ok
            self.dndEnabled = dndEnabled
            self.nextDndEndTs = nextDndEndTs
            self.nextDndStartTs = nextDndStartTs
            self.snoozeEnabled = snoozeEnabled
        }
    }
}

extension SlackContracts2.Dnd.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Info: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts2.Dnd.Reply.Info.Ok
        public var dndEnabled: Bool?
        public var nextDndEndTs: Int64?
        public var nextDndStartTs: Int64?
        public var snoozeEnabled: Bool?
        public var snoozeEndtime: Int64?
        public var snoozeRemaining: Int64?

        public init(dndEnabled: Bool? = nil, nextDndEndTs: Int64? = nil, nextDndStartTs: Int64? = nil, snoozeEnabled: Bool? = nil, snoozeEndtime: Int64? = nil, snoozeRemaining: Int64? = nil) {
            self.dndEnabled = dndEnabled
            self.nextDndEndTs = nextDndEndTs
            self.nextDndStartTs = nextDndStartTs
            self.snoozeEnabled = snoozeEnabled
            self.snoozeEndtime = snoozeEndtime
            self.snoozeRemaining = snoozeRemaining
            self.ok = .`true`
        }

        private init(ok: SlackContracts2.Dnd.Reply.Info.Ok, dndEnabled: Bool?, nextDndEndTs: Int64?, nextDndStartTs: Int64?, snoozeEnabled: Bool?, snoozeEndtime: Int64?, snoozeRemaining: Int64?) {
            self.ok = ok
            self.dndEnabled = dndEnabled
            self.nextDndEndTs = nextDndEndTs
            self.nextDndStartTs = nextDndStartTs
            self.snoozeEnabled = snoozeEnabled
            self.snoozeEndtime = snoozeEndtime
            self.snoozeRemaining = snoozeRemaining
        }
    }
}

extension SlackContracts2.Dnd.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetSnooze: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts2.Dnd.Reply.SetSnooze.Ok
        public var snoozeEnabled: Bool?
        public var snoozeEndtime: Int64?
        public var snoozeRemaining: Int64?

        public init(snoozeEnabled: Bool? = nil, snoozeEndtime: Int64? = nil, snoozeRemaining: Int64? = nil) {
            self.snoozeEnabled = snoozeEnabled
            self.snoozeEndtime = snoozeEndtime
            self.snoozeRemaining = snoozeRemaining
            self.ok = .`true`
        }

        private init(ok: SlackContracts2.Dnd.Reply.SetSnooze.Ok, snoozeEnabled: Bool?, snoozeEndtime: Int64?, snoozeRemaining: Int64?) {
            self.ok = ok
            self.snoozeEnabled = snoozeEnabled
            self.snoozeEndtime = snoozeEndtime
            self.snoozeRemaining = snoozeRemaining
        }
    }
}

extension SlackContracts2.Dnd.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamInfo: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts2.Dnd.Reply.TeamInfo.Ok
        @Rest
        public var additional: [String: JSON]

        public init(additional: [String: JSON] = [:]) {
            self.additional = additional
            self.ok = .`true`
        }

        private init(ok: SlackContracts2.Dnd.Reply.TeamInfo.Ok, additional: [String: JSON]) {
            self.ok = ok
            self.additional = additional
        }
    }
}

extension SlackContracts2.Dnd.Reply.EndDnd.Ok {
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

extension SlackContracts2.Dnd.Reply.EndDnd {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts2.Dnd.Reply.EndSnooze.Ok {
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

extension SlackContracts2.Dnd.Reply.EndSnooze {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts2.Dnd.Reply.Info.Ok {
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

extension SlackContracts2.Dnd.Reply.Info {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts2.Dnd.Reply.SetSnooze.Ok {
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

extension SlackContracts2.Dnd.Reply.SetSnooze {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts2.Dnd.Reply.TeamInfo.Ok {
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

extension SlackContracts2.Dnd.Reply.TeamInfo {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
