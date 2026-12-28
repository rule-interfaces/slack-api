public import Coder
public import Email
import Email_Form
import Email_JSON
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

extension SlackContracts2.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Profile: Profile.Interface, Sendable {
        public protocol Interface {
            func get(_ query: SlackContracts2.Users.Profile.Request.GetQuery) async throws(Slack.Failure) -> SlackContracts2.Users.Profile.Reply.Get
            func set(_ request: SlackContracts2.Users.Profile.Request.Set) async throws(Slack.Failure) -> SlackContracts2.Users.Profile.Reply.Set
        }
    }
}

extension SlackContracts2.Users.Profile: HTTP.Interface {}

extension SlackContracts2.Users.Profile.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/users.profile.get"
        HTTP.Query.form(SlackContracts2.Users.Profile.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Users.Profile.Reply.Get.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Users.Profile.Reply.Get.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Users.Profile.Set: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/users.profile.set"
        HTTP.Body.form(SlackContracts2.Users.Profile.Request.Set.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Users.Profile.Reply.Set.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Users.Profile.Reply.Set.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Users.Profile {
    public enum Request {}
}

extension SlackContracts2.Users.Profile.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var includeLabels: Bool?
        public var user: String?

        public init(includeLabels: Bool? = nil, user: String? = nil) {
            self.includeLabels = includeLabels
            self.user = user
        }
    }
}

extension SlackContracts2.Users.Profile.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Set: Hashable, Sendable, Form.Coded {
        public var name: String?
        public var profile: String?
        public var user: String?
        public var value: String?

        public init(name: String? = nil, profile: String? = nil, user: String? = nil, value: String? = nil) {
            self.name = name
            self.profile = profile
            self.user = user
            self.value = value
        }
    }
}

extension SlackContracts2.Users.Profile {
    public enum Reply {}
}

extension SlackContracts2.Users.Profile.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts2.Users.Profile.Reply.Get.Ok
        public var profile: Slack.ObjsUserProfile

        @inline(never)
        public init(profile: Slack.ObjsUserProfile) {
            self.profile = profile
            self.ok = .`true`
        }

        private init(ok: SlackContracts2.Users.Profile.Reply.Get.Ok, profile: Slack.ObjsUserProfile) {
            self.ok = ok
            self.profile = profile
        }
    }
}

extension SlackContracts2.Users.Profile.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Set: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts2.Users.Profile.Reply.Set.Ok
        public var profile: Slack.ObjsUserProfile
        public var emailPending: Coder::Coder.Text<Email::Email.Address>?
        public var username: String?

        @inline(never)
        public init(profile: Slack.ObjsUserProfile, emailPending: Coder::Coder.Text<Email::Email.Address>? = nil, username: String? = nil) {
            self.profile = profile
            self.emailPending = emailPending
            self.username = username
            self.ok = .`true`
        }

        private init(ok: SlackContracts2.Users.Profile.Reply.Set.Ok, profile: Slack.ObjsUserProfile, emailPending: Coder::Coder.Text<Email::Email.Address>?, username: String?) {
            self.ok = ok
            self.profile = profile
            self.emailPending = emailPending
            self.username = username
        }
    }
}

extension SlackContracts2.Users.Profile.Reply.Get.Ok {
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

extension SlackContracts2.Users.Profile.Reply.Get {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts2.Users.Profile.Reply.Set.Ok {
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

extension SlackContracts2.Users.Profile.Reply.Set {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
