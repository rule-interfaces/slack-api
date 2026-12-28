public import Coder
import Coder_Macros
public import Email
import Email_Form
import Email_JSON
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
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            var profile: SlackContracts2.Users.Profile { get }
            func conversations(_ query: SlackContracts2.Users.Request.ConversationsQuery) async throws(Slack.Failure) -> SlackContracts2.Users.Reply.Conversations
            func deletePhoto() async throws(Slack.Failure) -> SlackContracts2.Users.Reply.DeletePhoto
            func getPresence(_ query: SlackContracts2.Users.Request.GetPresenceQuery) async throws(Slack.Failure) -> SlackContracts2.Users.Reply.GetPresence
            func identity() async throws(Slack.Failure) -> SlackContracts2.Users.Reply.Identity
            func info(_ query: SlackContracts2.Users.Request.InfoQuery) async throws(Slack.Failure) -> SlackContracts2.Users.Reply.Info
            func list(_ query: SlackContracts2.Users.Request.ListQuery) async throws(Slack.Failure) -> SlackContracts2.Users.Reply.List
            func lookupByEmail(_ query: SlackContracts2.Users.Request.LookupByEmailQuery) async throws(Slack.Failure) -> SlackContracts2.Users.Reply.LookupByEmail
            func setActive() async throws(Slack.Failure) -> SlackContracts2.Users.Reply.SetActive
            func setPhoto(_ request: SlackContracts2.Users.Request.SetPhoto) async throws(Slack.Failure) -> SlackContracts2.Users.Reply.SetPhoto
            func setPresence(_ request: SlackContracts2.Users.Request.SetPresence) async throws(Slack.Failure) -> SlackContracts2.Users.Reply.SetPresence
        }
    }
}

extension SlackContracts2.Users: HTTP.Interface {}

extension SlackContracts2.Users.Conversations: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/users.conversations"
        HTTP.Query.form(SlackContracts2.Users.Request.ConversationsQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Users.Reply.Conversations.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Users.Reply.Conversations.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Users.DeletePhoto: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/users.deletePhoto"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Users.Reply.DeletePhoto.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Users.Reply.DeletePhoto.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Users.GetPresence: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/users.getPresence"
        HTTP.Query.form(SlackContracts2.Users.Request.GetPresenceQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Users.Reply.GetPresence.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Users.Reply.GetPresence.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Users.Identity: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/users.identity"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Users.Reply.Identity.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Users.Reply.Identity.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Users.Info: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/users.info"
        HTTP.Query.form(SlackContracts2.Users.Request.InfoQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Users.Reply.Info.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Users.Reply.Info.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Users.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/users.list"
        HTTP.Query.form(SlackContracts2.Users.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Users.Reply.List.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Users.Reply.List.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Users.LookupByEmail: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/users.lookupByEmail"
        HTTP.Query.form(SlackContracts2.Users.Request.LookupByEmailQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Users.Reply.LookupByEmail.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Users.Reply.LookupByEmail.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Users.SetActive: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/users.setActive"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Users.Reply.SetActive.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Users.Reply.SetActive.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Users.SetPhoto: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/users.setPhoto"
        HTTP.Body.form(SlackContracts2.Users.Request.SetPhoto.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Users.Reply.SetPhoto.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Users.Reply.SetPhoto.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Users.SetPresence: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/users.setPresence"
        HTTP.Body.form(SlackContracts2.Users.Request.SetPresence.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Users.Reply.SetPresence.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Users.Reply.SetPresence.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Users {
    public enum Request {}
}

extension SlackContracts2.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ConversationsQuery: Hashable, Sendable, Form.Coded {
        public var user: String?
        public var types: String?
        public var excludeArchived: Bool?
        public var limit: Int64?
        public var cursor: String?

        public init(user: String? = nil, types: String? = nil, excludeArchived: Bool? = nil, limit: Int64? = nil, cursor: String? = nil) {
            self.user = user
            self.types = types
            self.excludeArchived = excludeArchived
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension SlackContracts2.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetPresenceQuery: Hashable, Sendable, Form.Coded {
        public var user: String?

        public init(user: String? = nil) {
            self.user = user
        }
    }
}

extension SlackContracts2.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct InfoQuery: Hashable, Sendable, Form.Coded {
        public var includeLocale: Bool?
        public var user: String?

        public init(includeLocale: Bool? = nil, user: String? = nil) {
            self.includeLocale = includeLocale
            self.user = user
        }
    }
}

extension SlackContracts2.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var cursor: String?
        public var includeLocale: Bool?

        public init(limit: Int64? = nil, cursor: String? = nil, includeLocale: Bool? = nil) {
            self.limit = limit
            self.cursor = cursor
            self.includeLocale = includeLocale
        }
    }
}

extension SlackContracts2.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct LookupByEmailQuery: Hashable, Sendable, Form.Coded {
        public var email: String

        public init(email: String) {
            self.email = email
        }
    }
}

extension SlackContracts2.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SetPhoto: Hashable, Sendable, Form.Coded {
        public var cropW: String?
        public var cropX: String?
        public var cropY: String?
        public var image: String?

        public init(cropW: String? = nil, cropX: String? = nil, cropY: String? = nil, image: String? = nil) {
            self.cropW = cropW
            self.cropX = cropX
            self.cropY = cropY
            self.image = image
        }
    }
}

extension SlackContracts2.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SetPresence: Hashable, Sendable, Form.Coded {
        public var presence: String

        public init(presence: String) {
            self.presence = presence
        }
    }
}

extension SlackContracts2.Users {
    public enum Reply {}
}

extension SlackContracts2.Users.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conversations: Hashable, Sendable, JSON.Coded {
        public var channels: [Slack.ObjsConversation]
        public let ok: SlackContracts2.Users.Reply.Conversations.Ok
        public var responseMetadata: SlackContracts2.Users.Reply.Conversations.ResponseMetadata?
        @Rest
        public var additional: [String: JSON]

        public init(channels: [Slack.ObjsConversation], responseMetadata: SlackContracts2.Users.Reply.Conversations.ResponseMetadata? = nil, additional: [String: JSON] = [:]) {
            self.channels = channels
            self.responseMetadata = responseMetadata
            self.additional = additional
            self.ok = .`true`
        }

        private init(
            channels: [Slack.ObjsConversation],
            ok: SlackContracts2.Users.Reply.Conversations.Ok,
            responseMetadata: SlackContracts2.Users.Reply.Conversations.ResponseMetadata?,
            additional: [String: JSON]
        ) {
            self.channels = channels
            self.ok = ok
            self.responseMetadata = responseMetadata
            self.additional = additional
        }
    }
}

extension SlackContracts2.Users.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletePhoto: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts2.Users.Reply.DeletePhoto.Ok

        public init() {
            self.ok = .`true`
        }

        private init(ok: SlackContracts2.Users.Reply.DeletePhoto.Ok) {
            self.ok = ok
        }
    }
}

extension SlackContracts2.Users.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetPresence: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts2.Users.Reply.GetPresence.Ok
        public var presence: String
        public var autoAway: Bool?
        public var connectionCount: Int64?
        public var lastActivity: Int64?
        public var manualAway: Bool?
        public var online: Bool?
        @Rest
        public var additional: [String: JSON]

        public init(
            presence: String,
            autoAway: Bool? = nil,
            connectionCount: Int64? = nil,
            lastActivity: Int64? = nil,
            manualAway: Bool? = nil,
            online: Bool? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.presence = presence
            self.autoAway = autoAway
            self.connectionCount = connectionCount
            self.lastActivity = lastActivity
            self.manualAway = manualAway
            self.online = online
            self.additional = additional
            self.ok = .`true`
        }

        private init(
            ok: SlackContracts2.Users.Reply.GetPresence.Ok,
            presence: String,
            autoAway: Bool?,
            connectionCount: Int64?,
            lastActivity: Int64?,
            manualAway: Bool?,
            online: Bool?,
            additional: [String: JSON]
        ) {
            self.ok = ok
            self.presence = presence
            self.autoAway = autoAway
            self.connectionCount = connectionCount
            self.lastActivity = lastActivity
            self.manualAway = manualAway
            self.online = online
            self.additional = additional
        }
    }
}

extension SlackContracts2.Users.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Identity: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts2.Users.Reply.Identity.Ok
        public var team: SlackContracts2.Users.Reply.Identity.Team
        public var user: SlackContracts2.Users.Reply.Identity.User

        public init(team: SlackContracts2.Users.Reply.Identity.Team, user: SlackContracts2.Users.Reply.Identity.User) {
            self.team = team
            self.user = user
            self.ok = .`true`
        }

        private init(ok: SlackContracts2.Users.Reply.Identity.Ok, team: SlackContracts2.Users.Reply.Identity.Team, user: SlackContracts2.Users.Reply.Identity.User) {
            self.ok = ok
            self.team = team
            self.user = user
        }
    }
}

extension SlackContracts2.Users.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Info: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts2.Users.Reply.Info.Ok
        public var user: Slack.ObjsUser
        @Rest
        public var additional: [String: JSON]

        @inline(never)
        public init(user: Slack.ObjsUser, additional: [String: JSON] = [:]) {
            self.user = user
            self.additional = additional
            self.ok = .`true`
        }

        private init(ok: SlackContracts2.Users.Reply.Info.Ok, user: Slack.ObjsUser, additional: [String: JSON]) {
            self.ok = ok
            self.user = user
            self.additional = additional
        }
    }
}

extension SlackContracts2.Users.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var cacheTs: Int64
        public var members: [Slack.ObjsUser]
        public let ok: SlackContracts2.Users.Reply.List.Ok
        public var responseMetadata: Slack.ObjsResponseMetadata?

        public init(cacheTs: Int64, members: [Slack.ObjsUser], responseMetadata: Slack.ObjsResponseMetadata? = nil) {
            self.cacheTs = cacheTs
            self.members = members
            self.responseMetadata = responseMetadata
            self.ok = .`true`
        }

        private init(cacheTs: Int64, members: [Slack.ObjsUser], ok: SlackContracts2.Users.Reply.List.Ok, responseMetadata: Slack.ObjsResponseMetadata?) {
            self.cacheTs = cacheTs
            self.members = members
            self.ok = ok
            self.responseMetadata = responseMetadata
        }
    }
}

extension SlackContracts2.Users.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LookupByEmail: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts2.Users.Reply.LookupByEmail.Ok
        public var user: Slack.ObjsUser
        @Rest
        public var additional: [String: JSON]

        @inline(never)
        public init(user: Slack.ObjsUser, additional: [String: JSON] = [:]) {
            self.user = user
            self.additional = additional
            self.ok = .`true`
        }

        private init(ok: SlackContracts2.Users.Reply.LookupByEmail.Ok, user: Slack.ObjsUser, additional: [String: JSON]) {
            self.ok = ok
            self.user = user
            self.additional = additional
        }
    }
}

extension SlackContracts2.Users.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetActive: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts2.Users.Reply.SetActive.Ok

        public init() {
            self.ok = .`true`
        }

        private init(ok: SlackContracts2.Users.Reply.SetActive.Ok) {
            self.ok = ok
        }
    }
}

extension SlackContracts2.Users.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetPhoto: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts2.Users.Reply.SetPhoto.Ok
        public var profile: SlackContracts2.Users.Reply.SetPhoto.Profile?

        public init(profile: SlackContracts2.Users.Reply.SetPhoto.Profile? = nil) {
            self.profile = profile
            self.ok = .`true`
        }

        private init(ok: SlackContracts2.Users.Reply.SetPhoto.Ok, profile: SlackContracts2.Users.Reply.SetPhoto.Profile?) {
            self.ok = ok
            self.profile = profile
        }
    }
}

extension SlackContracts2.Users.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetPresence: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts2.Users.Reply.SetPresence.Ok

        public init() {
            self.ok = .`true`
        }

        private init(ok: SlackContracts2.Users.Reply.SetPresence.Ok) {
            self.ok = ok
        }
    }
}

extension SlackContracts2.Users.Reply.Conversations.Ok {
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

extension SlackContracts2.Users.Reply.Conversations {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts2.Users.Reply.Conversations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseMetadata: Hashable, Sendable, JSON.Coded {
        public var nextCursor: String

        public init(nextCursor: String) {
            self.nextCursor = nextCursor
        }
    }
}

extension SlackContracts2.Users.Reply.DeletePhoto.Ok {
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

extension SlackContracts2.Users.Reply.DeletePhoto {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts2.Users.Reply.GetPresence.Ok {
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

extension SlackContracts2.Users.Reply.GetPresence {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts2.Users.Reply.Identity.Ok {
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

extension SlackContracts2.Users.Reply.Identity {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts2.Users.Reply.Identity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Team: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var domain: String?
        @Named("image_102")
        public var image102: String?
        @Named("image_132")
        public var image132: String?
        @Named("image_230")
        public var image230: String?
        @Named("image_34")
        public var image34: String?
        @Named("image_44")
        public var image44: String?
        @Named("image_68")
        public var image68: String?
        @Named("image_88")
        public var image88: String?
        public var imageDefault: Bool?
        public var name: String?

        public init(
            id: String,
            domain: String? = nil,
            image102: String? = nil,
            image132: String? = nil,
            image230: String? = nil,
            image34: String? = nil,
            image44: String? = nil,
            image68: String? = nil,
            image88: String? = nil,
            imageDefault: Bool? = nil,
            name: String? = nil
        ) {
            self.id = id
            self.domain = domain
            self.image102 = image102
            self.image132 = image132
            self.image230 = image230
            self.image34 = image34
            self.image44 = image44
            self.image68 = image68
            self.image88 = image88
            self.imageDefault = imageDefault
            self.name = name
        }
    }
}

extension SlackContracts2.Users.Reply.Identity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var email: Coder::Coder.Text<Email::Email.Address>?
        @Named("image_192")
        public var image192: String?
        @Named("image_24")
        public var image24: String?
        @Named("image_32")
        public var image32: String?
        @Named("image_48")
        public var image48: String?
        @Named("image_512")
        public var image512: String?
        @Named("image_72")
        public var image72: String?

        public init(
            id: String,
            name: String,
            email: Coder::Coder.Text<Email::Email.Address>? = nil,
            image192: String? = nil,
            image24: String? = nil,
            image32: String? = nil,
            image48: String? = nil,
            image512: String? = nil,
            image72: String? = nil
        ) {
            self.id = id
            self.name = name
            self.email = email
            self.image192 = image192
            self.image24 = image24
            self.image32 = image32
            self.image48 = image48
            self.image512 = image512
            self.image72 = image72
        }
    }
}

extension SlackContracts2.Users.Reply.Info.Ok {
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

extension SlackContracts2.Users.Reply.Info {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts2.Users.Reply.List.Ok {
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

extension SlackContracts2.Users.Reply.List {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts2.Users.Reply.LookupByEmail.Ok {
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

extension SlackContracts2.Users.Reply.LookupByEmail {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts2.Users.Reply.SetActive.Ok {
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

extension SlackContracts2.Users.Reply.SetActive {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts2.Users.Reply.SetPhoto.Ok {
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

extension SlackContracts2.Users.Reply.SetPhoto {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts2.Users.Reply.SetPhoto {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Profile: Hashable, Sendable, JSON.Coded {
        public var avatarHash: String
        @Named("image_1024")
        public var image1024: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        @Named("image_192")
        public var image192: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        @Named("image_24")
        public var image24: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        @Named("image_32")
        public var image32: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        @Named("image_48")
        public var image48: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        @Named("image_512")
        public var image512: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        @Named("image_72")
        public var image72: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var imageOriginal: Coder::Coder.Text<IETF.RFC.`3986`.URI>

        public init(
            avatarHash: String,
            image1024: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            image192: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            image24: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            image32: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            image48: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            image512: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            image72: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            imageOriginal: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        ) {
            self.avatarHash = avatarHash
            self.image1024 = image1024
            self.image192 = image192
            self.image24 = image24
            self.image32 = image32
            self.image48 = image48
            self.image512 = image512
            self.image72 = image72
            self.imageOriginal = imageOriginal
        }
    }
}

extension SlackContracts2.Users.Reply.SetPresence.Ok {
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

extension SlackContracts2.Users.Reply.SetPresence {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
