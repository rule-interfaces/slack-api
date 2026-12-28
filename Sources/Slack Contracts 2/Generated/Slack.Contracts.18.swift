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
    public struct Team: Team.Interface, Sendable {
        public protocol Interface {
            var profile: SlackContracts2.Team.Profile { get }
            func accessLogs(_ query: SlackContracts2.Team.Request.AccessLogsQuery) async throws(Slack.Failure) -> SlackContracts2.Team.Reply.AccessLogs
            func billableInfo(_ query: SlackContracts2.Team.Request.BillableInfoQuery) async throws(Slack.Failure) -> SlackContracts2.Team.Reply.BillableInfo
            func info(_ query: SlackContracts2.Team.Request.InfoQuery) async throws(Slack.Failure) -> SlackContracts2.Team.Reply.Info
            func integrationLogs(_ query: SlackContracts2.Team.Request.IntegrationLogsQuery) async throws(Slack.Failure) -> SlackContracts2.Team.Reply.IntegrationLogs
        }
    }
}

extension SlackContracts2.Team: HTTP.Interface {}

extension SlackContracts2.Team.AccessLogs: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/team.accessLogs"
        HTTP.Query.form(SlackContracts2.Team.Request.AccessLogsQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Team.Reply.AccessLogs.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Team.Reply.AccessLogs.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Team.BillableInfo: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/team.billableInfo"
        HTTP.Query.form(SlackContracts2.Team.Request.BillableInfoQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Team.Reply.BillableInfo.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Team.Reply.BillableInfo.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Team.Info: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/team.info"
        HTTP.Query.form(SlackContracts2.Team.Request.InfoQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Team.Reply.Info.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Team.Reply.Info.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Team.IntegrationLogs: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/team.integrationLogs"
        HTTP.Query.form(SlackContracts2.Team.Request.IntegrationLogsQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Team.Reply.IntegrationLogs.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Team.Reply.IntegrationLogs.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Team {
    public enum Request {}
}

extension SlackContracts2.Team.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct AccessLogsQuery: Hashable, Sendable, Form.Coded {
        public var before: String?
        public var count: String?
        public var page: String?

        public init(before: String? = nil, count: String? = nil, page: String? = nil) {
            self.before = before
            self.count = count
            self.page = page
        }
    }
}

extension SlackContracts2.Team.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct BillableInfoQuery: Hashable, Sendable, Form.Coded {
        public var user: String?

        public init(user: String? = nil) {
            self.user = user
        }
    }
}

extension SlackContracts2.Team.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct InfoQuery: Hashable, Sendable, Form.Coded {
        public var team: String?

        public init(team: String? = nil) {
            self.team = team
        }
    }
}

extension SlackContracts2.Team.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct IntegrationLogsQuery: Hashable, Sendable, Form.Coded {
        public var appId: String?
        public var changeType: String?
        public var count: String?
        public var page: String?
        public var serviceId: String?
        public var user: String?

        public init(appId: String? = nil, changeType: String? = nil, count: String? = nil, page: String? = nil, serviceId: String? = nil, user: String? = nil) {
            self.appId = appId
            self.changeType = changeType
            self.count = count
            self.page = page
            self.serviceId = serviceId
            self.user = user
        }
    }
}

extension SlackContracts2.Team {
    public enum Reply {}
}

extension SlackContracts2.Team.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessLogs: Hashable, Sendable, JSON.Coded {
        public var logins: [SlackContracts2.Team.Reply.AccessLogs.Logins]
        public let ok: SlackContracts2.Team.Reply.AccessLogs.Ok
        public var paging: Slack.ObjsPaging

        public init(logins: [SlackContracts2.Team.Reply.AccessLogs.Logins], paging: Slack.ObjsPaging) {
            self.logins = logins
            self.paging = paging
            self.ok = .`true`
        }

        private init(logins: [SlackContracts2.Team.Reply.AccessLogs.Logins], ok: SlackContracts2.Team.Reply.AccessLogs.Ok, paging: Slack.ObjsPaging) {
            self.logins = logins
            self.ok = ok
            self.paging = paging
        }
    }
}

extension SlackContracts2.Team.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillableInfo: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts2.Team.Reply.BillableInfo.Ok
        @Rest
        public var additional: [String: JSON]

        public init(additional: [String: JSON] = [:]) {
            self.additional = additional
            self.ok = .`true`
        }

        private init(ok: SlackContracts2.Team.Reply.BillableInfo.Ok, additional: [String: JSON]) {
            self.ok = ok
            self.additional = additional
        }
    }
}

extension SlackContracts2.Team.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Info: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts2.Team.Reply.Info.Ok
        public var team: Slack.ObjsTeam

        public init(team: Slack.ObjsTeam) {
            self.team = team
            self.ok = .`true`
        }

        private init(ok: SlackContracts2.Team.Reply.Info.Ok, team: Slack.ObjsTeam) {
            self.ok = ok
            self.team = team
        }
    }
}

extension SlackContracts2.Team.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationLogs: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts2.Team.Reply.IntegrationLogs.Ok
        public var logs: [SlackContracts2.Team.Reply.IntegrationLogs.Logs]?
        public var paging: Slack.ObjsPaging?

        public init(logs: [SlackContracts2.Team.Reply.IntegrationLogs.Logs]? = nil, paging: Slack.ObjsPaging? = nil) {
            self.logs = logs
            self.paging = paging
            self.ok = .`true`
        }

        private init(ok: SlackContracts2.Team.Reply.IntegrationLogs.Ok, logs: [SlackContracts2.Team.Reply.IntegrationLogs.Logs]?, paging: Slack.ObjsPaging?) {
            self.ok = ok
            self.logs = logs
            self.paging = paging
        }
    }
}

extension SlackContracts2.Team.Reply.AccessLogs.Ok {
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

extension SlackContracts2.Team.Reply.AccessLogs {
    @Coded(keys: .snake)
    public struct Logins: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var dateFirst: Int64
        public var dateLast: Int64
        public var userAgent: String
        public var userId: String
        public var username: String
        public var country: String?
        public var ip: String?
        public var isp: String?
        public var region: String?

        public init(
            count: Int64,
            dateFirst: Int64,
            dateLast: Int64,
            userAgent: String,
            userId: String,
            username: String,
            country: String? = nil,
            ip: String? = nil,
            isp: String? = nil,
            region: String? = nil
        ) {
            self.count = count
            self.dateFirst = dateFirst
            self.dateLast = dateLast
            self.userAgent = userAgent
            self.userId = userId
            self.username = username
            self.country = country
            self.ip = ip
            self.isp = isp
            self.region = region
        }
    }
}

extension SlackContracts2.Team.Reply.AccessLogs {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts2.Team.Reply.BillableInfo.Ok {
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

extension SlackContracts2.Team.Reply.BillableInfo {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts2.Team.Reply.Info.Ok {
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

extension SlackContracts2.Team.Reply.Info {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts2.Team.Reply.IntegrationLogs.Ok {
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

extension SlackContracts2.Team.Reply.IntegrationLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Logs: Hashable, Sendable, JSON.Coded {
        public var appId: String
        public var appType: String
        public var changeType: String
        public var date: String
        public var scope: String
        public var userId: String
        public var userName: String
        public var adminAppId: String?
        public var channel: String?
        public var serviceId: String?
        public var serviceType: String?

        public init(
            appId: String,
            appType: String,
            changeType: String,
            date: String,
            scope: String,
            userId: String,
            userName: String,
            adminAppId: String? = nil,
            channel: String? = nil,
            serviceId: String? = nil,
            serviceType: String? = nil
        ) {
            self.appId = appId
            self.appType = appType
            self.changeType = changeType
            self.date = date
            self.scope = scope
            self.userId = userId
            self.userName = userName
            self.adminAppId = adminAppId
            self.channel = channel
            self.serviceId = serviceId
            self.serviceType = serviceType
        }
    }
}

extension SlackContracts2.Team.Reply.IntegrationLogs {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
