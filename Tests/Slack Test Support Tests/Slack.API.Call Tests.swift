import Byte
import Slack
import Standard_Library_Extensions_Test_Support
import Testing

@Suite
struct `Slack.API.Call Tests` {
    @Test(.hang)
    func `a call type is named and called through the public import`() async throws {
        let message = Slack.API.Chat.Request.PostMessage(channel: "C1H9RESGL", text: "Hello.")
        let call: Slack.API.Call = .chat(.postMessage(.init(message)))
        #expect(call == .chat(.postMessage(.init(message))))

        let slack = Slack.Path(
            Slack.API(sending: { _ in
                HTTP.Router.Response(status: .ok, headers: [], content: #"{"ok":false,"error":"is_archived"}"#.utf8.map(Byte.init(bitPattern:)))
            })
        )
        await #expect(throws: Slack.Failure.refused(.ok, code: "is_archived")) {
            try await slack.chat.postMessage(channel: message.channel, text: message.text)
        }
    }
}
