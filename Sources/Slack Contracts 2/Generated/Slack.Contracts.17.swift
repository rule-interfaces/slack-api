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

extension SlackContracts2.Team {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Profile: Profile.Interface, Sendable {
        public protocol Interface {
            func get(_ query: SlackContracts2.Team.Profile.Request.GetQuery) async throws(Slack.Failure) -> SlackContracts2.Team.Profile.Reply.Get
        }
    }
}

extension SlackContracts2.Team.Profile: HTTP.Interface {}

extension SlackContracts2.Team.Profile.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/team.profile.get"
        HTTP.Query.form(SlackContracts2.Team.Profile.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Team.Profile.Reply.Get.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Team.Profile.Reply.Get.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Team.Profile {
    public enum Request {}
}

extension SlackContracts2.Team.Profile.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var visibility: String?

        public init(visibility: String? = nil) {
            self.visibility = visibility
        }
    }
}

extension SlackContracts2.Team.Profile {
    public enum Reply {}
}

extension SlackContracts2.Team.Profile.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts2.Team.Profile.Reply.Get.Ok
        public var profile: SlackContracts2.Team.Profile.Reply.Get.Profile

        public init(profile: SlackContracts2.Team.Profile.Reply.Get.Profile) {
            self.profile = profile
            self.ok = .`true`
        }

        private init(ok: SlackContracts2.Team.Profile.Reply.Get.Ok, profile: SlackContracts2.Team.Profile.Reply.Get.Profile) {
            self.ok = ok
            self.profile = profile
        }
    }
}

extension SlackContracts2.Team.Profile.Reply.Get.Ok {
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

extension SlackContracts2.Team.Profile.Reply.Get {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts2.Team.Profile.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Profile: Hashable, Sendable, JSON.Coded {
        public var fields: [Slack.ObjsTeamProfileField]

        public init(fields: [Slack.ObjsTeamProfileField]) {
            self.fields = fields
        }
    }
}
