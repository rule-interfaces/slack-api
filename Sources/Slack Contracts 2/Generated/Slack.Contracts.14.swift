public import Coder
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Slack_Types

extension SlackContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rtm: Rtm.Interface, Sendable {
        public protocol Interface {
            func connect(_ query: SlackContracts2.Rtm.Request.ConnectQuery) async throws(Slack.Failure) -> SlackContracts2.Rtm.Reply.Connect
        }
    }
}

extension SlackContracts2.Rtm: HTTP.Interface {}

extension SlackContracts2.Rtm.Connect: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/rtm.connect"
        HTTP.Query.form(SlackContracts2.Rtm.Request.ConnectQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Rtm.Reply.Connect.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Rtm.Reply.Connect.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Rtm {
    public enum Request {}
}

extension SlackContracts2.Rtm.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ConnectQuery: Hashable, Sendable, Form.Coded {
        public var batchPresenceAware: Bool?
        public var presenceSub: Bool?

        public init(batchPresenceAware: Bool? = nil, presenceSub: Bool? = nil) {
            self.batchPresenceAware = batchPresenceAware
            self.presenceSub = presenceSub
        }
    }
}

extension SlackContracts2.Rtm {
    public enum Reply {}
}

extension SlackContracts2.Rtm.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Connect: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts2.Rtm.Reply.Connect.Ok
        public var `self`: SlackContracts2.Rtm.Reply.Connect.SelfValue
        public var team: SlackContracts2.Rtm.Reply.Connect.Team
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>

        public init(self _self: SlackContracts2.Rtm.Reply.Connect.SelfValue, team: SlackContracts2.Rtm.Reply.Connect.Team, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>) {
            self.`self` = _self
            self.team = team
            self.url = url
            self.ok = .`true`
        }

        private init(
            ok: SlackContracts2.Rtm.Reply.Connect.Ok,
            self _self: SlackContracts2.Rtm.Reply.Connect.SelfValue,
            team: SlackContracts2.Rtm.Reply.Connect.Team,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        ) {
            self.ok = ok
            self.`self` = _self
            self.team = team
            self.url = url
        }
    }
}

extension SlackContracts2.Rtm.Reply.Connect.Ok {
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

extension SlackContracts2.Rtm.Reply.Connect {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts2.Rtm.Reply.Connect {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SelfValue: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String

        public init(id: String, name: String) {
            self.id = id
            self.name = name
        }
    }
}

extension SlackContracts2.Rtm.Reply.Connect {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Team: Hashable, Sendable, JSON.Coded {
        public var domain: String
        public var id: String
        public var name: String

        public init(domain: String, id: String, name: String) {
            self.domain = domain
            self.id = id
            self.name = name
        }
    }
}
