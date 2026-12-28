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
    public struct Views: Views.Interface, Sendable {
        public protocol Interface {
            func open(_ query: SlackContracts2.Views.Request.OpenQuery) async throws(Slack.Failure) -> SlackContracts2.Views.Reply.Open
            func publish(_ query: SlackContracts2.Views.Request.PublishQuery) async throws(Slack.Failure) -> SlackContracts2.Views.Reply.Publish
            func push(_ query: SlackContracts2.Views.Request.PushQuery) async throws(Slack.Failure) -> SlackContracts2.Views.Reply.Push
            func update(_ query: SlackContracts2.Views.Request.UpdateQuery) async throws(Slack.Failure) -> SlackContracts2.Views.Reply.Update
        }
    }
}

extension SlackContracts2.Views: HTTP.Interface {}

extension SlackContracts2.Views.Open: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/views.open"
        HTTP.Query.form(SlackContracts2.Views.Request.OpenQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Views.Reply.Open.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Views.Reply.Open.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Views.Publish: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/views.publish"
        HTTP.Query.form(SlackContracts2.Views.Request.PublishQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Views.Reply.Publish.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Views.Reply.Publish.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Views.Push: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/views.push"
        HTTP.Query.form(SlackContracts2.Views.Request.PushQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Views.Reply.Push.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Views.Reply.Push.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Views.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/views.update"
        HTTP.Query.form(SlackContracts2.Views.Request.UpdateQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Views.Reply.Update.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Views.Reply.Update.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Views {
    public enum Request {}
}

extension SlackContracts2.Views.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct OpenQuery: Hashable, Sendable, Form.Coded {
        public var triggerId: String
        public var view: String

        public init(triggerId: String, view: String) {
            self.triggerId = triggerId
            self.view = view
        }
    }
}

extension SlackContracts2.Views.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct PublishQuery: Hashable, Sendable, Form.Coded {
        public var userId: String
        public var view: String
        public var hash: String?

        public init(userId: String, view: String, hash: String? = nil) {
            self.userId = userId
            self.view = view
            self.hash = hash
        }
    }
}

extension SlackContracts2.Views.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct PushQuery: Hashable, Sendable, Form.Coded {
        public var triggerId: String
        public var view: String

        public init(triggerId: String, view: String) {
            self.triggerId = triggerId
            self.view = view
        }
    }
}

extension SlackContracts2.Views.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var viewId: String?
        public var externalId: String?
        public var view: String?
        public var hash: String?

        public init(viewId: String? = nil, externalId: String? = nil, view: String? = nil, hash: String? = nil) {
            self.viewId = viewId
            self.externalId = externalId
            self.view = view
            self.hash = hash
        }
    }
}

extension SlackContracts2.Views {
    public enum Reply {}
}

extension SlackContracts2.Views.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Open: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts2.Views.Reply.Open.Ok
        @Rest
        public var additional: [String: JSON]

        public init(additional: [String: JSON] = [:]) {
            self.additional = additional
            self.ok = .`true`
        }

        private init(ok: SlackContracts2.Views.Reply.Open.Ok, additional: [String: JSON]) {
            self.ok = ok
            self.additional = additional
        }
    }
}

extension SlackContracts2.Views.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Publish: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts2.Views.Reply.Publish.Ok
        @Rest
        public var additional: [String: JSON]

        public init(additional: [String: JSON] = [:]) {
            self.additional = additional
            self.ok = .`true`
        }

        private init(ok: SlackContracts2.Views.Reply.Publish.Ok, additional: [String: JSON]) {
            self.ok = ok
            self.additional = additional
        }
    }
}

extension SlackContracts2.Views.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Push: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts2.Views.Reply.Push.Ok
        @Rest
        public var additional: [String: JSON]

        public init(additional: [String: JSON] = [:]) {
            self.additional = additional
            self.ok = .`true`
        }

        private init(ok: SlackContracts2.Views.Reply.Push.Ok, additional: [String: JSON]) {
            self.ok = ok
            self.additional = additional
        }
    }
}

extension SlackContracts2.Views.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts2.Views.Reply.Update.Ok
        @Rest
        public var additional: [String: JSON]

        public init(additional: [String: JSON] = [:]) {
            self.additional = additional
            self.ok = .`true`
        }

        private init(ok: SlackContracts2.Views.Reply.Update.Ok, additional: [String: JSON]) {
            self.ok = ok
            self.additional = additional
        }
    }
}

extension SlackContracts2.Views.Reply.Open.Ok {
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

extension SlackContracts2.Views.Reply.Open {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts2.Views.Reply.Publish.Ok {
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

extension SlackContracts2.Views.Reply.Publish {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts2.Views.Reply.Push.Ok {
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

extension SlackContracts2.Views.Reply.Push {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts2.Views.Reply.Update.Ok {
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

extension SlackContracts2.Views.Reply.Update {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
