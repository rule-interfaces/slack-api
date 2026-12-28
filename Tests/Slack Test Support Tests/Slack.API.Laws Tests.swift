import Slack
import Slack_Test_Support
import Testing

@Suite
struct `Slack.API.Laws Tests` {
    @Test
    func `a call printed as a request reads back`() throws {
        #expect(try Slack.API.Laws.reads(.chat(.postMessage(.init(.init(channel: "C1H9RESGL", text: "Hello."))))))
    }
}
