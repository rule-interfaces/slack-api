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
    public struct Files: Files.Interface, Sendable {
        public protocol Interface {
            var comments: SlackContracts2.Files.Comments { get }
            var remote: SlackContracts2.Files.Remote { get }
            func delete(_ request: SlackContracts2.Files.Request.Delete) async throws(Slack.Failure) -> SlackContracts2.Files.Reply.Delete
            func info(_ query: SlackContracts2.Files.Request.InfoQuery) async throws(Slack.Failure) -> SlackContracts2.Files.Reply.Info
            func list(_ query: SlackContracts2.Files.Request.ListQuery) async throws(Slack.Failure) -> SlackContracts2.Files.Reply.List
            func revokePublicURL(_ request: SlackContracts2.Files.Request.RevokePublicURL) async throws(Slack.Failure) -> SlackContracts2.Files.Reply.RevokePublicURL
            func sharedPublicURL(_ request: SlackContracts2.Files.Request.SharedPublicURL) async throws(Slack.Failure) -> SlackContracts2.Files.Reply.SharedPublicURL
            func upload(_ request: SlackContracts2.Files.Request.Upload) async throws(Slack.Failure) -> SlackContracts2.Files.Reply.Upload
        }
    }
}

extension SlackContracts2.Files: HTTP.Interface {}

extension SlackContracts2.Files.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/files.delete"
        HTTP.Body.form(SlackContracts2.Files.Request.Delete.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Files.Reply.Delete.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Files.Reply.Delete.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Files.Info: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/files.info"
        HTTP.Query.form(SlackContracts2.Files.Request.InfoQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Files.Reply.Info.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Files.Reply.Info.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Files.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/files.list"
        HTTP.Query.form(SlackContracts2.Files.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Files.Reply.List.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Files.Reply.List.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Files.RevokePublicURL: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/files.revokePublicURL"
        HTTP.Body.form(SlackContracts2.Files.Request.RevokePublicURL.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Files.Reply.RevokePublicURL.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Files.Reply.RevokePublicURL.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Files.SharedPublicURL: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/files.sharedPublicURL"
        HTTP.Body.form(SlackContracts2.Files.Request.SharedPublicURL.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Files.Reply.SharedPublicURL.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Files.Reply.SharedPublicURL.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Files.Upload: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/files.upload"
        HTTP.Body.form(SlackContracts2.Files.Request.Upload.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Files.Reply.Upload.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Files.Reply.Upload.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Files {
    public enum Request {}
}

extension SlackContracts2.Files.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Delete: Hashable, Sendable, Form.Coded {
        public var file: String?

        public init(file: String? = nil) {
            self.file = file
        }
    }
}

extension SlackContracts2.Files.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct InfoQuery: Hashable, Sendable, Form.Coded {
        public var file: String?
        public var count: String?
        public var page: String?
        public var limit: Int64?
        public var cursor: String?

        public init(file: String? = nil, count: String? = nil, page: String? = nil, limit: Int64? = nil, cursor: String? = nil) {
            self.file = file
            self.count = count
            self.page = page
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension SlackContracts2.Files.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var user: String?
        public var channel: String?
        public var tsFrom: Double?
        public var tsTo: Double?
        public var types: String?
        public var count: String?
        public var page: String?
        public var showFilesHiddenByLimit: Bool?

        public init(
            user: String? = nil,
            channel: String? = nil,
            tsFrom: Double? = nil,
            tsTo: Double? = nil,
            types: String? = nil,
            count: String? = nil,
            page: String? = nil,
            showFilesHiddenByLimit: Bool? = nil
        ) {
            self.user = user
            self.channel = channel
            self.tsFrom = tsFrom
            self.tsTo = tsTo
            self.types = types
            self.count = count
            self.page = page
            self.showFilesHiddenByLimit = showFilesHiddenByLimit
        }
    }
}

extension SlackContracts2.Files.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct RevokePublicURL: Hashable, Sendable, Form.Coded {
        public var file: String?

        public init(file: String? = nil) {
            self.file = file
        }
    }
}

extension SlackContracts2.Files.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SharedPublicURL: Hashable, Sendable, Form.Coded {
        public var file: String?

        public init(file: String? = nil) {
            self.file = file
        }
    }
}

extension SlackContracts2.Files.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Upload: Hashable, Sendable, Form.Coded {
        public var file: String?
        public var content: String?
        public var filetype: String?
        public var filename: String?
        public var title: String?
        public var initialComment: String?
        public var channels: String?
        public var threadTs: Double?

        public init(
            file: String? = nil,
            content: String? = nil,
            filetype: String? = nil,
            filename: String? = nil,
            title: String? = nil,
            initialComment: String? = nil,
            channels: String? = nil,
            threadTs: Double? = nil
        ) {
            self.file = file
            self.content = content
            self.filetype = filetype
            self.filename = filename
            self.title = title
            self.initialComment = initialComment
            self.channels = channels
            self.threadTs = threadTs
        }
    }
}

extension SlackContracts2.Files {
    public enum Reply {}
}

extension SlackContracts2.Files.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts2.Files.Reply.Delete.Ok

        public init() {
            self.ok = .`true`
        }

        private init(ok: SlackContracts2.Files.Reply.Delete.Ok) {
            self.ok = ok
        }
    }
}

extension SlackContracts2.Files.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Info: Hashable, Sendable, JSON.Coded {
        public var comments: [JSON]
        public var file: Slack.ObjsFile
        public let ok: SlackContracts2.Files.Reply.Info.Ok
        public var contentHtml: JSON?
        public var editor: String?
        public var paging: Slack.ObjsPaging?
        public var responseMetadata: Slack.ObjsResponseMetadata?

        @inline(never)
        public init(comments: [JSON], file: Slack.ObjsFile, contentHtml: JSON? = nil, editor: String? = nil, paging: Slack.ObjsPaging? = nil, responseMetadata: Slack.ObjsResponseMetadata? = nil) {
            self.comments = comments
            self.file = file
            self.contentHtml = contentHtml
            self.editor = editor
            self.paging = paging
            self.responseMetadata = responseMetadata
            self.ok = .`true`
        }

        private init(
            comments: [JSON],
            file: Slack.ObjsFile,
            ok: SlackContracts2.Files.Reply.Info.Ok,
            contentHtml: JSON?,
            editor: String?,
            paging: Slack.ObjsPaging?,
            responseMetadata: Slack.ObjsResponseMetadata?
        ) {
            self.comments = comments
            self.file = file
            self.ok = ok
            self.contentHtml = contentHtml
            self.editor = editor
            self.paging = paging
            self.responseMetadata = responseMetadata
        }
    }
}

extension SlackContracts2.Files.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var files: [Slack.ObjsFile]
        public let ok: SlackContracts2.Files.Reply.List.Ok
        public var paging: Slack.ObjsPaging

        public init(files: [Slack.ObjsFile], paging: Slack.ObjsPaging) {
            self.files = files
            self.paging = paging
            self.ok = .`true`
        }

        private init(files: [Slack.ObjsFile], ok: SlackContracts2.Files.Reply.List.Ok, paging: Slack.ObjsPaging) {
            self.files = files
            self.ok = ok
            self.paging = paging
        }
    }
}

extension SlackContracts2.Files.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RevokePublicURL: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts2.Files.Reply.RevokePublicURL.Ok
        public var file: Slack.ObjsFile?

        @inline(never)
        public init(file: Slack.ObjsFile? = nil) {
            self.file = file
            self.ok = .`true`
        }

        private init(ok: SlackContracts2.Files.Reply.RevokePublicURL.Ok, file: Slack.ObjsFile?) {
            self.ok = ok
            self.file = file
        }
    }
}

extension SlackContracts2.Files.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharedPublicURL: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts2.Files.Reply.SharedPublicURL.Ok
        public var file: Slack.ObjsFile?

        @inline(never)
        public init(file: Slack.ObjsFile? = nil) {
            self.file = file
            self.ok = .`true`
        }

        private init(ok: SlackContracts2.Files.Reply.SharedPublicURL.Ok, file: Slack.ObjsFile?) {
            self.ok = ok
            self.file = file
        }
    }
}

extension SlackContracts2.Files.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Upload: Hashable, Sendable, JSON.Coded {
        public var file: Slack.ObjsFile
        public let ok: SlackContracts2.Files.Reply.Upload.Ok

        @inline(never)
        public init(file: Slack.ObjsFile) {
            self.file = file
            self.ok = .`true`
        }

        private init(file: Slack.ObjsFile, ok: SlackContracts2.Files.Reply.Upload.Ok) {
            self.file = file
            self.ok = ok
        }
    }
}

extension SlackContracts2.Files.Reply.Delete.Ok {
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

extension SlackContracts2.Files.Reply.Delete {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts2.Files.Reply.Info.Ok {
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

extension SlackContracts2.Files.Reply.Info {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts2.Files.Reply.List.Ok {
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

extension SlackContracts2.Files.Reply.List {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts2.Files.Reply.RevokePublicURL.Ok {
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

extension SlackContracts2.Files.Reply.RevokePublicURL {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts2.Files.Reply.SharedPublicURL.Ok {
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

extension SlackContracts2.Files.Reply.SharedPublicURL {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts2.Files.Reply.Upload.Ok {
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

extension SlackContracts2.Files.Reply.Upload {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
