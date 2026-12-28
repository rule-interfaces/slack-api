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

extension SlackContracts2.Files {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Remote: Remote.Interface, Sendable {
        public protocol Interface {
            func add(_ request: SlackContracts2.Files.Remote.Request.Add) async throws(Slack.Failure) -> SlackContracts2.Files.Remote.Reply.Add
            func info(_ query: SlackContracts2.Files.Remote.Request.InfoQuery) async throws(Slack.Failure) -> SlackContracts2.Files.Remote.Reply.Info
            func list(_ query: SlackContracts2.Files.Remote.Request.ListQuery) async throws(Slack.Failure) -> SlackContracts2.Files.Remote.Reply.List
            func remove(_ request: SlackContracts2.Files.Remote.Request.Remove) async throws(Slack.Failure) -> SlackContracts2.Files.Remote.Reply.Remove
            func share(_ query: SlackContracts2.Files.Remote.Request.ShareQuery) async throws(Slack.Failure) -> SlackContracts2.Files.Remote.Reply.Share
            func update(_ request: SlackContracts2.Files.Remote.Request.Update) async throws(Slack.Failure) -> SlackContracts2.Files.Remote.Reply.Update
        }
    }
}

extension SlackContracts2.Files.Remote: HTTP.Interface {}

extension SlackContracts2.Files.Remote.Add: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/files.remote.add"
        HTTP.Body.form(SlackContracts2.Files.Remote.Request.Add.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Files.Remote.Reply.Add.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Files.Remote.Reply.Add.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Files.Remote.Info: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/files.remote.info"
        HTTP.Query.form(SlackContracts2.Files.Remote.Request.InfoQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Files.Remote.Reply.Info.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Files.Remote.Reply.Info.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Files.Remote.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/files.remote.list"
        HTTP.Query.form(SlackContracts2.Files.Remote.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Files.Remote.Reply.List.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Files.Remote.Reply.List.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Files.Remote.Remove: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/files.remote.remove"
        HTTP.Body.form(SlackContracts2.Files.Remote.Request.Remove.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Files.Remote.Reply.Remove.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Files.Remote.Reply.Remove.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Files.Remote.Share: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/files.remote.share"
        HTTP.Query.form(SlackContracts2.Files.Remote.Request.ShareQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Files.Remote.Reply.Share.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Files.Remote.Reply.Share.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Files.Remote.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/files.remote.update"
        HTTP.Body.form(SlackContracts2.Files.Remote.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Files.Remote.Reply.Update.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Files.Remote.Reply.Update.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Files.Remote {
    public enum Request {}
}

extension SlackContracts2.Files.Remote.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Add: Hashable, Sendable, Form.Coded {
        public var externalId: String?
        public var title: String?
        public var filetype: String?
        public var externalUrl: String?
        public var previewImage: String?
        public var indexableFileContents: String?

        public init(externalId: String? = nil, title: String? = nil, filetype: String? = nil, externalUrl: String? = nil, previewImage: String? = nil, indexableFileContents: String? = nil) {
            self.externalId = externalId
            self.title = title
            self.filetype = filetype
            self.externalUrl = externalUrl
            self.previewImage = previewImage
            self.indexableFileContents = indexableFileContents
        }
    }
}

extension SlackContracts2.Files.Remote.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct InfoQuery: Hashable, Sendable, Form.Coded {
        public var file: String?
        public var externalId: String?

        public init(file: String? = nil, externalId: String? = nil) {
            self.file = file
            self.externalId = externalId
        }
    }
}

extension SlackContracts2.Files.Remote.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var channel: String?
        public var tsFrom: Double?
        public var tsTo: Double?
        public var limit: Int64?
        public var cursor: String?

        public init(channel: String? = nil, tsFrom: Double? = nil, tsTo: Double? = nil, limit: Int64? = nil, cursor: String? = nil) {
            self.channel = channel
            self.tsFrom = tsFrom
            self.tsTo = tsTo
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension SlackContracts2.Files.Remote.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Remove: Hashable, Sendable, Form.Coded {
        public var file: String?
        public var externalId: String?

        public init(file: String? = nil, externalId: String? = nil) {
            self.file = file
            self.externalId = externalId
        }
    }
}

extension SlackContracts2.Files.Remote.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ShareQuery: Hashable, Sendable, Form.Coded {
        public var file: String?
        public var externalId: String?
        public var channels: String?

        public init(file: String? = nil, externalId: String? = nil, channels: String? = nil) {
            self.file = file
            self.externalId = externalId
            self.channels = channels
        }
    }
}

extension SlackContracts2.Files.Remote.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        public var file: String?
        public var externalId: String?
        public var title: String?
        public var filetype: String?
        public var externalUrl: String?
        public var previewImage: String?
        public var indexableFileContents: String?

        public init(
            file: String? = nil,
            externalId: String? = nil,
            title: String? = nil,
            filetype: String? = nil,
            externalUrl: String? = nil,
            previewImage: String? = nil,
            indexableFileContents: String? = nil
        ) {
            self.file = file
            self.externalId = externalId
            self.title = title
            self.filetype = filetype
            self.externalUrl = externalUrl
            self.previewImage = previewImage
            self.indexableFileContents = indexableFileContents
        }
    }
}

extension SlackContracts2.Files.Remote {
    public enum Reply {}
}

extension SlackContracts2.Files.Remote.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Add: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts2.Files.Remote.Reply.Add.Ok
        @Rest
        public var additional: [String: JSON]

        public init(additional: [String: JSON] = [:]) {
            self.additional = additional
            self.ok = .`true`
        }

        private init(ok: SlackContracts2.Files.Remote.Reply.Add.Ok, additional: [String: JSON]) {
            self.ok = ok
            self.additional = additional
        }
    }
}

extension SlackContracts2.Files.Remote.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Info: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts2.Files.Remote.Reply.Info.Ok
        @Rest
        public var additional: [String: JSON]

        public init(additional: [String: JSON] = [:]) {
            self.additional = additional
            self.ok = .`true`
        }

        private init(ok: SlackContracts2.Files.Remote.Reply.Info.Ok, additional: [String: JSON]) {
            self.ok = ok
            self.additional = additional
        }
    }
}

extension SlackContracts2.Files.Remote.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts2.Files.Remote.Reply.List.Ok
        @Rest
        public var additional: [String: JSON]

        public init(additional: [String: JSON] = [:]) {
            self.additional = additional
            self.ok = .`true`
        }

        private init(ok: SlackContracts2.Files.Remote.Reply.List.Ok, additional: [String: JSON]) {
            self.ok = ok
            self.additional = additional
        }
    }
}

extension SlackContracts2.Files.Remote.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Remove: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts2.Files.Remote.Reply.Remove.Ok
        @Rest
        public var additional: [String: JSON]

        public init(additional: [String: JSON] = [:]) {
            self.additional = additional
            self.ok = .`true`
        }

        private init(ok: SlackContracts2.Files.Remote.Reply.Remove.Ok, additional: [String: JSON]) {
            self.ok = ok
            self.additional = additional
        }
    }
}

extension SlackContracts2.Files.Remote.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Share: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts2.Files.Remote.Reply.Share.Ok
        @Rest
        public var additional: [String: JSON]

        public init(additional: [String: JSON] = [:]) {
            self.additional = additional
            self.ok = .`true`
        }

        private init(ok: SlackContracts2.Files.Remote.Reply.Share.Ok, additional: [String: JSON]) {
            self.ok = ok
            self.additional = additional
        }
    }
}

extension SlackContracts2.Files.Remote.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts2.Files.Remote.Reply.Update.Ok
        @Rest
        public var additional: [String: JSON]

        public init(additional: [String: JSON] = [:]) {
            self.additional = additional
            self.ok = .`true`
        }

        private init(ok: SlackContracts2.Files.Remote.Reply.Update.Ok, additional: [String: JSON]) {
            self.ok = ok
            self.additional = additional
        }
    }
}

extension SlackContracts2.Files.Remote.Reply.Add.Ok {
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

extension SlackContracts2.Files.Remote.Reply.Add {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts2.Files.Remote.Reply.Info.Ok {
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

extension SlackContracts2.Files.Remote.Reply.Info {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts2.Files.Remote.Reply.List.Ok {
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

extension SlackContracts2.Files.Remote.Reply.List {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts2.Files.Remote.Reply.Remove.Ok {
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

extension SlackContracts2.Files.Remote.Reply.Remove {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts2.Files.Remote.Reply.Share.Ok {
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

extension SlackContracts2.Files.Remote.Reply.Share {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts2.Files.Remote.Reply.Update.Ok {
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

extension SlackContracts2.Files.Remote.Reply.Update {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
