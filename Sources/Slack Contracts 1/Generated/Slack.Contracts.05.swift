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
    public struct Ekm: Ekm.Interface, Sendable {
        public protocol Interface {
            func listOriginalConnectedChannelInfo(
                _ query: SlackContracts1.Admin.Conversations.Ekm.Request.ListOriginalConnectedChannelInfoQuery
            ) async throws(Slack.Failure) -> SlackContracts1.Admin.Conversations.Ekm.Reply.ListOriginalConnectedChannelInfo
        }
    }
}

extension SlackContracts1.Admin.Conversations.Ekm: HTTP.Interface {}

extension SlackContracts1.Admin.Conversations.Ekm.ListOriginalConnectedChannelInfo: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/admin.conversations.ekm.listOriginalConnectedChannelInfo"
        HTTP.Query.form(SlackContracts1.Admin.Conversations.Ekm.Request.ListOriginalConnectedChannelInfoQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts1.Admin.Conversations.Ekm.Reply.ListOriginalConnectedChannelInfo.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts1.Admin.Conversations.Ekm.Reply.ListOriginalConnectedChannelInfo.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts1.Admin.Conversations.Ekm {
    public enum Request {}
}

extension SlackContracts1.Admin.Conversations.Ekm.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListOriginalConnectedChannelInfoQuery: Hashable, Sendable, Form.Coded {
        public var channelIds: String?
        public var teamIds: String?
        public var limit: Int64?
        public var cursor: String?

        public init(channelIds: String? = nil, teamIds: String? = nil, limit: Int64? = nil, cursor: String? = nil) {
            self.channelIds = channelIds
            self.teamIds = teamIds
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension SlackContracts1.Admin.Conversations.Ekm {
    public enum Reply {}
}

extension SlackContracts1.Admin.Conversations.Ekm.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListOriginalConnectedChannelInfo: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts1.Admin.Conversations.Ekm.Reply.ListOriginalConnectedChannelInfo.Ok
        @Rest
        public var additional: [String: JSON]

        public init(additional: [String: JSON] = [:]) {
            self.additional = additional
            self.ok = .`true`
        }

        private init(ok: SlackContracts1.Admin.Conversations.Ekm.Reply.ListOriginalConnectedChannelInfo.Ok, additional: [String: JSON]) {
            self.ok = ok
            self.additional = additional
        }
    }
}

extension SlackContracts1.Admin.Conversations.Ekm.Reply.ListOriginalConnectedChannelInfo.Ok {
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

extension SlackContracts1.Admin.Conversations.Ekm.Reply.ListOriginalConnectedChannelInfo {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
