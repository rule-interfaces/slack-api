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

extension SlackContracts1.Admin {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Conversations: Conversations.Interface, Sendable {
        public protocol Interface {
            var ekm: SlackContracts1.Admin.Conversations.Ekm { get }
            var restrictAccess: SlackContracts1.Admin.Conversations.RestrictAccess { get }
            func archive(_ request: SlackContracts1.Admin.Conversations.Request.Archive) async throws(Slack.Failure) -> SlackContracts1.Admin.Conversations.Reply.Archive
            func convertToPrivate(_ request: SlackContracts1.Admin.Conversations.Request.ConvertToPrivate) async throws(Slack.Failure) -> SlackContracts1.Admin.Conversations.Reply.ConvertToPrivate
            func create(_ request: SlackContracts1.Admin.Conversations.Request.Create) async throws(Slack.Failure) -> SlackContracts1.Admin.Conversations.Reply.Create
            func delete(_ request: SlackContracts1.Admin.Conversations.Request.Delete) async throws(Slack.Failure) -> SlackContracts1.Admin.Conversations.Reply.Delete
            func disconnectShared(_ request: SlackContracts1.Admin.Conversations.Request.DisconnectShared) async throws(Slack.Failure) -> SlackContracts1.Admin.Conversations.Reply.DisconnectShared
            func getConversationPrefs(
                _ query: SlackContracts1.Admin.Conversations.Request.GetConversationPrefsQuery
            ) async throws(Slack.Failure) -> SlackContracts1.Admin.Conversations.Reply.GetConversationPrefs
            func getTeams(_ query: SlackContracts1.Admin.Conversations.Request.GetTeamsQuery) async throws(Slack.Failure) -> SlackContracts1.Admin.Conversations.Reply.GetTeams
            func invite(_ request: SlackContracts1.Admin.Conversations.Request.Invite) async throws(Slack.Failure) -> SlackContracts1.Admin.Conversations.Reply.Invite
            func rename(_ request: SlackContracts1.Admin.Conversations.Request.Rename) async throws(Slack.Failure) -> SlackContracts1.Admin.Conversations.Reply.Rename
            func search(_ query: SlackContracts1.Admin.Conversations.Request.SearchQuery) async throws(Slack.Failure) -> SlackContracts1.Admin.Conversations.Reply.Search
            func setConversationPrefs(
                _ request: SlackContracts1.Admin.Conversations.Request.SetConversationPrefs
            ) async throws(Slack.Failure) -> SlackContracts1.Admin.Conversations.Reply.SetConversationPrefs
            func setTeams(_ request: SlackContracts1.Admin.Conversations.Request.SetTeams) async throws(Slack.Failure) -> SlackContracts1.Admin.Conversations.Reply.SetTeams
            func unarchive(_ request: SlackContracts1.Admin.Conversations.Request.Unarchive) async throws(Slack.Failure) -> SlackContracts1.Admin.Conversations.Reply.Unarchive
        }
    }
}

extension SlackContracts1.Admin.Conversations: HTTP.Interface {}

extension SlackContracts1.Admin.Conversations.Archive: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/admin.conversations.archive"
        HTTP.Body.form(SlackContracts1.Admin.Conversations.Request.Archive.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts1.Admin.Conversations.Reply.Archive.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts1.Admin.Conversations.Reply.Archive.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts1.Admin.Conversations.ConvertToPrivate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/admin.conversations.convertToPrivate"
        HTTP.Body.form(SlackContracts1.Admin.Conversations.Request.ConvertToPrivate.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts1.Admin.Conversations.Reply.ConvertToPrivate.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts1.Admin.Conversations.Reply.ConvertToPrivate.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts1.Admin.Conversations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/admin.conversations.create"
        HTTP.Body.form(SlackContracts1.Admin.Conversations.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts1.Admin.Conversations.Reply.Create.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts1.Admin.Conversations.Reply.Create.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts1.Admin.Conversations.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/admin.conversations.delete"
        HTTP.Body.form(SlackContracts1.Admin.Conversations.Request.Delete.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts1.Admin.Conversations.Reply.Delete.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts1.Admin.Conversations.Reply.Delete.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts1.Admin.Conversations.DisconnectShared: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/admin.conversations.disconnectShared"
        HTTP.Body.form(SlackContracts1.Admin.Conversations.Request.DisconnectShared.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts1.Admin.Conversations.Reply.DisconnectShared.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts1.Admin.Conversations.Reply.DisconnectShared.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts1.Admin.Conversations.GetConversationPrefs: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/admin.conversations.getConversationPrefs"
        HTTP.Query.form(SlackContracts1.Admin.Conversations.Request.GetConversationPrefsQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts1.Admin.Conversations.Reply.GetConversationPrefs.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts1.Admin.Conversations.Reply.GetConversationPrefs.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts1.Admin.Conversations.GetTeams: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/admin.conversations.getTeams"
        HTTP.Query.form(SlackContracts1.Admin.Conversations.Request.GetTeamsQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts1.Admin.Conversations.Reply.GetTeams.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts1.Admin.Conversations.Reply.GetTeams.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts1.Admin.Conversations.Invite: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/admin.conversations.invite"
        HTTP.Body.form(SlackContracts1.Admin.Conversations.Request.Invite.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts1.Admin.Conversations.Reply.Invite.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts1.Admin.Conversations.Reply.Invite.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts1.Admin.Conversations.Rename: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/admin.conversations.rename"
        HTTP.Body.form(SlackContracts1.Admin.Conversations.Request.Rename.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts1.Admin.Conversations.Reply.Rename.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts1.Admin.Conversations.Reply.Rename.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts1.Admin.Conversations.Search: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/admin.conversations.search"
        HTTP.Query.form(SlackContracts1.Admin.Conversations.Request.SearchQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts1.Admin.Conversations.Reply.Search.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts1.Admin.Conversations.Reply.Search.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts1.Admin.Conversations.SetConversationPrefs: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/admin.conversations.setConversationPrefs"
        HTTP.Body.form(SlackContracts1.Admin.Conversations.Request.SetConversationPrefs.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts1.Admin.Conversations.Reply.SetConversationPrefs.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts1.Admin.Conversations.Reply.SetConversationPrefs.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts1.Admin.Conversations.SetTeams: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/admin.conversations.setTeams"
        HTTP.Body.form(SlackContracts1.Admin.Conversations.Request.SetTeams.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts1.Admin.Conversations.Reply.SetTeams.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts1.Admin.Conversations.Reply.SetTeams.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts1.Admin.Conversations.Unarchive: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/admin.conversations.unarchive"
        HTTP.Body.form(SlackContracts1.Admin.Conversations.Request.Unarchive.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts1.Admin.Conversations.Reply.Unarchive.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts1.Admin.Conversations.Reply.Unarchive.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts1.Admin.Conversations {
    public enum Request {}
}

extension SlackContracts1.Admin.Conversations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Archive: Hashable, Sendable, Form.Coded {
        public var channelId: String

        public init(channelId: String) {
            self.channelId = channelId
        }
    }
}

extension SlackContracts1.Admin.Conversations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ConvertToPrivate: Hashable, Sendable, Form.Coded {
        public var channelId: String

        public init(channelId: String) {
            self.channelId = channelId
        }
    }
}

extension SlackContracts1.Admin.Conversations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var name: String
        public var isPrivate: Bool
        public var description: String?
        public var orgWide: Bool?
        public var teamId: String?

        public init(name: String, isPrivate: Bool, description: String? = nil, orgWide: Bool? = nil, teamId: String? = nil) {
            self.name = name
            self.isPrivate = isPrivate
            self.description = description
            self.orgWide = orgWide
            self.teamId = teamId
        }
    }
}

extension SlackContracts1.Admin.Conversations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Delete: Hashable, Sendable, Form.Coded {
        public var channelId: String

        public init(channelId: String) {
            self.channelId = channelId
        }
    }
}

extension SlackContracts1.Admin.Conversations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DisconnectShared: Hashable, Sendable, Form.Coded {
        public var channelId: String
        public var leavingTeamIds: String?

        public init(channelId: String, leavingTeamIds: String? = nil) {
            self.channelId = channelId
            self.leavingTeamIds = leavingTeamIds
        }
    }
}

extension SlackContracts1.Admin.Conversations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetConversationPrefsQuery: Hashable, Sendable, Form.Coded {
        public var channelId: String

        public init(channelId: String) {
            self.channelId = channelId
        }
    }
}

extension SlackContracts1.Admin.Conversations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetTeamsQuery: Hashable, Sendable, Form.Coded {
        public var channelId: String
        public var cursor: String?
        public var limit: Int64?

        public init(channelId: String, cursor: String? = nil, limit: Int64? = nil) {
            self.channelId = channelId
            self.cursor = cursor
            self.limit = limit
        }
    }
}

extension SlackContracts1.Admin.Conversations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Invite: Hashable, Sendable, Form.Coded {
        public var userIds: String
        public var channelId: String

        public init(userIds: String, channelId: String) {
            self.userIds = userIds
            self.channelId = channelId
        }
    }
}

extension SlackContracts1.Admin.Conversations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Rename: Hashable, Sendable, Form.Coded {
        public var channelId: String
        public var name: String

        public init(channelId: String, name: String) {
            self.channelId = channelId
            self.name = name
        }
    }
}

extension SlackContracts1.Admin.Conversations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SearchQuery: Hashable, Sendable, Form.Coded {
        public var teamIds: String?
        public var query: String?
        public var limit: Int64?
        public var cursor: String?
        public var searchChannelTypes: String?
        public var sort: String?
        public var sortDir: String?

        public init(teamIds: String? = nil, query: String? = nil, limit: Int64? = nil, cursor: String? = nil, searchChannelTypes: String? = nil, sort: String? = nil, sortDir: String? = nil) {
            self.teamIds = teamIds
            self.query = query
            self.limit = limit
            self.cursor = cursor
            self.searchChannelTypes = searchChannelTypes
            self.sort = sort
            self.sortDir = sortDir
        }
    }
}

extension SlackContracts1.Admin.Conversations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SetConversationPrefs: Hashable, Sendable, Form.Coded {
        public var channelId: String
        public var prefs: String

        public init(channelId: String, prefs: String) {
            self.channelId = channelId
            self.prefs = prefs
        }
    }
}

extension SlackContracts1.Admin.Conversations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SetTeams: Hashable, Sendable, Form.Coded {
        public var channelId: String
        public var teamId: String?
        public var targetTeamIds: String?
        public var orgChannel: Bool?

        public init(channelId: String, teamId: String? = nil, targetTeamIds: String? = nil, orgChannel: Bool? = nil) {
            self.channelId = channelId
            self.teamId = teamId
            self.targetTeamIds = targetTeamIds
            self.orgChannel = orgChannel
        }
    }
}

extension SlackContracts1.Admin.Conversations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Unarchive: Hashable, Sendable, Form.Coded {
        public var channelId: String

        public init(channelId: String) {
            self.channelId = channelId
        }
    }
}

extension SlackContracts1.Admin.Conversations {
    public enum Reply {}
}

extension SlackContracts1.Admin.Conversations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Archive: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts1.Admin.Conversations.Reply.Archive.Ok

        public init() {
            self.ok = .`true`
        }

        private init(ok: SlackContracts1.Admin.Conversations.Reply.Archive.Ok) {
            self.ok = ok
        }
    }
}

extension SlackContracts1.Admin.Conversations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConvertToPrivate: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts1.Admin.Conversations.Reply.ConvertToPrivate.Ok

        public init() {
            self.ok = .`true`
        }

        private init(ok: SlackContracts1.Admin.Conversations.Reply.ConvertToPrivate.Ok) {
            self.ok = ok
        }
    }
}

extension SlackContracts1.Admin.Conversations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts1.Admin.Conversations.Reply.Create.Ok
        public var channelId: String?

        public init(channelId: String? = nil) {
            self.channelId = channelId
            self.ok = .`true`
        }

        private init(ok: SlackContracts1.Admin.Conversations.Reply.Create.Ok, channelId: String?) {
            self.ok = ok
            self.channelId = channelId
        }
    }
}

extension SlackContracts1.Admin.Conversations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts1.Admin.Conversations.Reply.Delete.Ok

        public init() {
            self.ok = .`true`
        }

        private init(ok: SlackContracts1.Admin.Conversations.Reply.Delete.Ok) {
            self.ok = ok
        }
    }
}

extension SlackContracts1.Admin.Conversations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DisconnectShared: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts1.Admin.Conversations.Reply.DisconnectShared.Ok

        public init() {
            self.ok = .`true`
        }

        private init(ok: SlackContracts1.Admin.Conversations.Reply.DisconnectShared.Ok) {
            self.ok = ok
        }
    }
}

extension SlackContracts1.Admin.Conversations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetConversationPrefs: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts1.Admin.Conversations.Reply.GetConversationPrefs.Ok
        public var prefs: SlackContracts1.Admin.Conversations.Reply.GetConversationPrefs.Prefs?

        public init(prefs: SlackContracts1.Admin.Conversations.Reply.GetConversationPrefs.Prefs? = nil) {
            self.prefs = prefs
            self.ok = .`true`
        }

        private init(ok: SlackContracts1.Admin.Conversations.Reply.GetConversationPrefs.Ok, prefs: SlackContracts1.Admin.Conversations.Reply.GetConversationPrefs.Prefs?) {
            self.ok = ok
            self.prefs = prefs
        }
    }
}

extension SlackContracts1.Admin.Conversations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetTeams: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts1.Admin.Conversations.Reply.GetTeams.Ok
        public var responseMetadata: SlackContracts1.Admin.Conversations.Reply.GetTeams.ResponseMetadata?
        public var teamIds: [String]?

        public init(responseMetadata: SlackContracts1.Admin.Conversations.Reply.GetTeams.ResponseMetadata? = nil, teamIds: [String]? = nil) {
            self.responseMetadata = responseMetadata
            self.teamIds = teamIds
            self.ok = .`true`
        }

        private init(ok: SlackContracts1.Admin.Conversations.Reply.GetTeams.Ok, responseMetadata: SlackContracts1.Admin.Conversations.Reply.GetTeams.ResponseMetadata?, teamIds: [String]?) {
            self.ok = ok
            self.responseMetadata = responseMetadata
            self.teamIds = teamIds
        }
    }
}

extension SlackContracts1.Admin.Conversations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Invite: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts1.Admin.Conversations.Reply.Invite.Ok

        public init() {
            self.ok = .`true`
        }

        private init(ok: SlackContracts1.Admin.Conversations.Reply.Invite.Ok) {
            self.ok = ok
        }
    }
}

extension SlackContracts1.Admin.Conversations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rename: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts1.Admin.Conversations.Reply.Rename.Ok

        public init() {
            self.ok = .`true`
        }

        private init(ok: SlackContracts1.Admin.Conversations.Reply.Rename.Ok) {
            self.ok = ok
        }
    }
}

extension SlackContracts1.Admin.Conversations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Search: Hashable, Sendable, JSON.Coded {
        public var channels: [Slack.ObjsChannel]
        public var nextCursor: String?

        public init(channels: [Slack.ObjsChannel], nextCursor: String? = nil) {
            self.channels = channels
            self.nextCursor = nextCursor
        }
    }
}

extension SlackContracts1.Admin.Conversations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetConversationPrefs: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts1.Admin.Conversations.Reply.SetConversationPrefs.Ok

        public init() {
            self.ok = .`true`
        }

        private init(ok: SlackContracts1.Admin.Conversations.Reply.SetConversationPrefs.Ok) {
            self.ok = ok
        }
    }
}

extension SlackContracts1.Admin.Conversations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetTeams: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts1.Admin.Conversations.Reply.SetTeams.Ok
        @Rest
        public var additional: [String: JSON]

        public init(additional: [String: JSON] = [:]) {
            self.additional = additional
            self.ok = .`true`
        }

        private init(ok: SlackContracts1.Admin.Conversations.Reply.SetTeams.Ok, additional: [String: JSON]) {
            self.ok = ok
            self.additional = additional
        }
    }
}

extension SlackContracts1.Admin.Conversations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Unarchive: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts1.Admin.Conversations.Reply.Unarchive.Ok

        public init() {
            self.ok = .`true`
        }

        private init(ok: SlackContracts1.Admin.Conversations.Reply.Unarchive.Ok) {
            self.ok = ok
        }
    }
}

extension SlackContracts1.Admin.Conversations.Reply.Archive.Ok {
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

extension SlackContracts1.Admin.Conversations.Reply.Archive {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts1.Admin.Conversations.Reply.ConvertToPrivate.Ok {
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

extension SlackContracts1.Admin.Conversations.Reply.ConvertToPrivate {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts1.Admin.Conversations.Reply.Create.Ok {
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

extension SlackContracts1.Admin.Conversations.Reply.Create {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts1.Admin.Conversations.Reply.Delete.Ok {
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

extension SlackContracts1.Admin.Conversations.Reply.Delete {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts1.Admin.Conversations.Reply.DisconnectShared.Ok {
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

extension SlackContracts1.Admin.Conversations.Reply.DisconnectShared {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts1.Admin.Conversations.Reply.GetConversationPrefs.Ok {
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

extension SlackContracts1.Admin.Conversations.Reply.GetConversationPrefs.Prefs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CanThread: Hashable, Sendable, JSON.Coded {
        public var type: [String]?
        public var user: [String]?

        public init(type: [String]? = nil, user: [String]? = nil) {
            self.type = type
            self.user = user
        }
    }
}

extension SlackContracts1.Admin.Conversations.Reply.GetConversationPrefs.Prefs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WhoCanPost: Hashable, Sendable, JSON.Coded {
        public var type: [String]?
        public var user: [String]?

        public init(type: [String]? = nil, user: [String]? = nil) {
            self.type = type
            self.user = user
        }
    }
}

extension SlackContracts1.Admin.Conversations.Reply.GetConversationPrefs {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts1.Admin.Conversations.Reply.GetConversationPrefs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Prefs: Hashable, Sendable, JSON.Coded {
        public var canThread: SlackContracts1.Admin.Conversations.Reply.GetConversationPrefs.Prefs.CanThread?
        public var whoCanPost: SlackContracts1.Admin.Conversations.Reply.GetConversationPrefs.Prefs.WhoCanPost?

        public init(
            canThread: SlackContracts1.Admin.Conversations.Reply.GetConversationPrefs.Prefs.CanThread? = nil,
            whoCanPost: SlackContracts1.Admin.Conversations.Reply.GetConversationPrefs.Prefs.WhoCanPost? = nil
        ) {
            self.canThread = canThread
            self.whoCanPost = whoCanPost
        }
    }
}

extension SlackContracts1.Admin.Conversations.Reply.GetTeams.Ok {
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

extension SlackContracts1.Admin.Conversations.Reply.GetTeams {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts1.Admin.Conversations.Reply.GetTeams {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseMetadata: Hashable, Sendable, JSON.Coded {
        public var nextCursor: String

        public init(nextCursor: String) {
            self.nextCursor = nextCursor
        }
    }
}

extension SlackContracts1.Admin.Conversations.Reply.Invite.Ok {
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

extension SlackContracts1.Admin.Conversations.Reply.Invite {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts1.Admin.Conversations.Reply.Rename.Ok {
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

extension SlackContracts1.Admin.Conversations.Reply.Rename {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts1.Admin.Conversations.Reply.SetConversationPrefs.Ok {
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

extension SlackContracts1.Admin.Conversations.Reply.SetConversationPrefs {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts1.Admin.Conversations.Reply.SetTeams.Ok {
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

extension SlackContracts1.Admin.Conversations.Reply.SetTeams {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts1.Admin.Conversations.Reply.Unarchive.Ok {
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

extension SlackContracts1.Admin.Conversations.Reply.Unarchive {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
