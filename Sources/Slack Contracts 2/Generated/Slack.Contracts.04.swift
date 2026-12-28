public import HTTP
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
    public struct Emoji: Emoji.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Slack.Failure) -> SlackContracts2.Emoji.Reply.List
        }
    }
}

extension SlackContracts2.Emoji: HTTP.Interface {}

extension SlackContracts2.Emoji.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/emoji.list"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts2.Emoji.Reply.List.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts2.Emoji.Reply.List.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts2.Emoji {
    public enum Reply {}
}

extension SlackContracts2.Emoji.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts2.Emoji.Reply.List.Ok
        @Rest
        public var additional: [String: JSON]

        public init(additional: [String: JSON] = [:]) {
            self.additional = additional
            self.ok = .`true`
        }

        private init(ok: SlackContracts2.Emoji.Reply.List.Ok, additional: [String: JSON]) {
            self.ok = ok
            self.additional = additional
        }
    }
}

extension SlackContracts2.Emoji.Reply.List.Ok {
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

extension SlackContracts2.Emoji.Reply.List {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
