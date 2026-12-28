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
    public struct Migration: Migration.Interface, Sendable {
        public protocol Interface {
            func exchange(_ query: SlackContracts2.Migration.Request.ExchangeQuery) async throws(Slack.Failure) -> SlackContracts2.Migration.Reply.Exchange
        }
    }
}

extension SlackContracts2.Migration: HTTP.Interface {}

extension SlackContracts2.Migration.Exchange: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/migration.exchange"
        HTTP.Query.form(SlackContracts2.Migration.Request.ExchangeQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Migration.Reply.Exchange.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Migration.Reply.Exchange.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Migration {
    public enum Request {}
}

extension SlackContracts2.Migration.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ExchangeQuery: Hashable, Sendable, Form.Coded {
        public var users: String
        public var teamId: String?
        public var toOld: Bool?

        public init(users: String, teamId: String? = nil, toOld: Bool? = nil) {
            self.users = users
            self.teamId = teamId
            self.toOld = toOld
        }
    }
}

extension SlackContracts2.Migration {
    public enum Reply {}
}

extension SlackContracts2.Migration.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Exchange: Hashable, Sendable, JSON.Coded {
        public var enterpriseId: String
        public let ok: SlackContracts2.Migration.Reply.Exchange.Ok
        public var teamId: String
        public var invalidUserIds: [String]?
        public var userIdMap: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(enterpriseId: String, teamId: String, invalidUserIds: [String]? = nil, userIdMap: JSON? = nil, additional: [String: JSON] = [:]) {
            self.enterpriseId = enterpriseId
            self.teamId = teamId
            self.invalidUserIds = invalidUserIds
            self.userIdMap = userIdMap
            self.additional = additional
            self.ok = .`true`
        }

        private init(enterpriseId: String, ok: SlackContracts2.Migration.Reply.Exchange.Ok, teamId: String, invalidUserIds: [String]?, userIdMap: JSON?, additional: [String: JSON]) {
            self.enterpriseId = enterpriseId
            self.ok = ok
            self.teamId = teamId
            self.invalidUserIds = invalidUserIds
            self.userIdMap = userIdMap
            self.additional = additional
        }
    }
}

extension SlackContracts2.Migration.Reply.Exchange.Ok {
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

extension SlackContracts2.Migration.Reply.Exchange {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
