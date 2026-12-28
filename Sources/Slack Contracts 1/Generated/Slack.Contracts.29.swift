public import Coder
import Coder_Macros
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

extension SlackContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bots: Bots.Interface, Sendable {
        public protocol Interface {
            func info(_ query: SlackContracts1.Bots.Request.InfoQuery) async throws(Slack.Failure) -> SlackContracts1.Bots.Reply.Info
        }
    }
}

extension SlackContracts1.Bots: HTTP.Interface {}

extension SlackContracts1.Bots.Info: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/bots.info"
        HTTP.Query.form(SlackContracts1.Bots.Request.InfoQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts1.Bots.Reply.Info.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts1.Bots.Reply.Info.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts1.Bots {
    public enum Request {}
}

extension SlackContracts1.Bots.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct InfoQuery: Hashable, Sendable, Form.Coded {
        public var bot: String?

        public init(bot: String? = nil) {
            self.bot = bot
        }
    }
}

extension SlackContracts1.Bots {
    public enum Reply {}
}

extension SlackContracts1.Bots.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Info: Hashable, Sendable, JSON.Coded {
        public var bot: SlackContracts1.Bots.Reply.Info.Bot
        public let ok: SlackContracts1.Bots.Reply.Info.Ok

        public init(bot: SlackContracts1.Bots.Reply.Info.Bot) {
            self.bot = bot
            self.ok = .`true`
        }

        private init(bot: SlackContracts1.Bots.Reply.Info.Bot, ok: SlackContracts1.Bots.Reply.Info.Ok) {
            self.bot = bot
            self.ok = ok
        }
    }
}

extension SlackContracts1.Bots.Reply.Info.Bot {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Icons: Hashable, Sendable, JSON.Coded {
        @Named("image_36")
        public var image36: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        @Named("image_48")
        public var image48: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        @Named("image_72")
        public var image72: Coder::Coder.Text<IETF.RFC.`3986`.URI>

        public init(image36: Coder::Coder.Text<IETF.RFC.`3986`.URI>, image48: Coder::Coder.Text<IETF.RFC.`3986`.URI>, image72: Coder::Coder.Text<IETF.RFC.`3986`.URI>) {
            self.image36 = image36
            self.image48 = image48
            self.image72 = image72
        }
    }
}

extension SlackContracts1.Bots.Reply.Info.Ok {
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

extension SlackContracts1.Bots.Reply.Info {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Bot: Hashable, Sendable, JSON.Coded {
        public var appId: String
        public var deleted: Bool
        public var icons: SlackContracts1.Bots.Reply.Info.Bot.Icons
        public var id: String
        public var name: String
        public var updated: Int64
        public var userId: String?

        public init(appId: String, deleted: Bool, icons: SlackContracts1.Bots.Reply.Info.Bot.Icons, id: String, name: String, updated: Int64, userId: String? = nil) {
            self.appId = appId
            self.deleted = deleted
            self.icons = icons
            self.id = id
            self.name = name
            self.updated = updated
            self.userId = userId
        }
    }
}

extension SlackContracts1.Bots.Reply.Info {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
