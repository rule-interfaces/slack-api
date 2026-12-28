public import Slack_Contracts_2
public import Slack_Types

extension Slack.Path {
    public struct Emoji: Sendable {
        package let contract: SlackContracts.API
    }
}

extension Slack.Path {
    public var emoji: Slack.Path.Emoji { .init(contract: contract) }
}

extension Slack.Path.Emoji {
    public func list() async throws(Slack.Failure) -> SlackContracts2.Emoji.Reply.List { try await self.contract.emoji.list() }
}
