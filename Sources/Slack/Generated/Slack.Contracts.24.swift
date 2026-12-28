public import Slack_Types

extension Slack.Path.Apps {
    public struct Event: Sendable {
        package let contract: SlackContracts.API
    }
}

extension Slack.Path.Apps {
    public var event: Slack.Path.Apps.Event { .init(contract: contract) }
}
