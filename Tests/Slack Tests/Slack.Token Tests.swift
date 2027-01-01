import Slack
import Testing

@Suite struct `Slack.Token Tests` {}

extension `Slack.Token Tests` {
    @Test
    func `a description that is not a literal makes the same value`() {
        let text: Swift.String = "xoxb-placeholder"

        #expect(Slack.Token(text).rawValue == text)
    }
}
