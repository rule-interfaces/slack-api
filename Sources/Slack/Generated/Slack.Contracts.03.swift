public import Slack_Types

extension Slack.Path {
    public struct Admin: Sendable {
        package let contract: SlackContracts.API
    }
}

extension Slack.Path {
    public var admin: Slack.Path.Admin { .init(contract: contract) }
}
