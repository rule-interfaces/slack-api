import Byte
import HTTP
import HTTP_Router
import IETF_RFC_9110
import Slack
import Testing

#if HTTPClient
    import HTTP_Client
    import HTTP_Client_Interface
    import Slack_HTTP_Client
    import Synchronization
#endif

@Suite
struct `Slack.API Tests` {
    struct Offline: Swift.Error {}

    static func answering(_ status: IETF.RFC.`9110`.Status, _ body: Swift.String) -> Slack.API {
        Slack.API(sending: { _ in
            HTTP.Router.Response(status: status, headers: [], content: body.utf8.map(Byte.init(bitPattern:)))
        })
    }

    @Test(
        .timeLimit(.minutes(1)),
        arguments: [
            (200, #"{"ok":false,"error":"channel_not_found"}"#, "channel_not_found"),
            (429, #"{"ok":false,"error":"ratelimited"}"#, "ratelimited"),
        ]
    )
    func `a reply that says ok false throws with Slack's word for the reason`(status: Swift.Int, body: Swift.String, code: Swift.String) async {
        let slack = Slack.Path(Self.answering(.init(status), body))

        await #expect(throws: Slack.Failure.refused(.init(status), code: code)) {
            try await slack.chat.postMessage(channel: "C1H9RESGL", text: "Hello.")
        }
    }

    @Test(.timeLimit(.minutes(1)))
    func `a call that gets no answer is unreachable`() async {
        let slack = Slack.Path(Slack.API(sending: { _ in throw Offline() }))

        await #expect(throws: Slack.Failure.unreachable) {
            try await slack.chat.postMessage(channel: "C1H9RESGL", text: "Hello.")
        }
    }

    @Test(.timeLimit(.minutes(1)))
    func `an answer that cannot be read is unreadable`() async {
        let slack = Slack.Path(Self.answering(.ok, "not JSON"))

        await #expect(throws: Slack.Failure.unreadable) {
            try await slack.chat.postMessage(channel: "C1H9RESGL", text: "Hello.")
        }
    }

    @Test(arguments: ["invalid_auth", nil] as [Swift.String?])
    func `a refusal is written as it is read`(code: Swift.String?) throws {
        let failure = Slack.Failure.refused(.ok, code: code)
        var response = HTTP.Router.Response(status: .ok)
        try Slack.Failure.Refusal(withinSuccess: true).serialize(failure, into: &response)

        #expect(try Slack.Failure.Refusal(withinSuccess: true).parse(&response) == failure)
    }

    @Test
    func `a failure without a refusal is not written`() {
        var response = HTTP.Router.Response(status: .ok)

        #expect(throws: HTTP.Router.Error.unprintable) {
            try Slack.Failure.refusal.serialize(.unreachable, into: &response)
        }
    }

    #if HTTPClient
        @Test(.timeLimit(.minutes(1)))
        func `a message goes to Slack with its method, address, token and form`() async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return HTTP.Router.Response(
                    status: .ok,
                    headers: [],
                    content: #"{"ok":false,"error":"not_in_channel"}"#.utf8.map(Byte.init(bitPattern:))
                )
            }
            let slack = Slack.Path(Slack.API(over: try Slack.client(token: "xoxb-placeholder", over: network)))

            await #expect(throws: Slack.Failure.refused(.ok, code: "not_in_channel")) {
                try await slack.chat.postMessage(channel: "C1H9RESGL", text: "Hello there.")
            }

            let request = try #require(asked.withLock { $0.first })
            #expect(request.method == .post)
            #expect(request.target.reference == "https://slack.com/api/chat.postMessage")
            #expect(request.headers[.authorization].first?.text == "Bearer xoxb-placeholder")
            #expect(request.headers[.contentType].first?.text == "application/x-www-form-urlencoded")
            #expect(
                Swift::String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self)
                    == "channel=C1H9RESGL&text=Hello+there."
            )
        }
    #endif
}
