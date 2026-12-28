public import Slack_Contracts_1
public import Slack_Types

extension Slack.Path.Chat {
    public struct ScheduledMessages: Sendable {
        package let contract: SlackContracts.API
    }
}

extension Slack.Path.Chat {
    public var scheduledMessages: Slack.Path.Chat.ScheduledMessages { .init(contract: contract) }
}

extension Slack.Path.Chat.ScheduledMessages {
    public func list(
        channel: String? = nil,
        latest: Double? = nil,
        oldest: Double? = nil,
        limit: Int64? = nil,
        cursor: String? = nil
    ) async throws(Slack.Failure) -> SlackContracts1.Chat.ScheduledMessages.Reply.List {
        try await self.contract.chat.scheduledMessages.list(SlackContracts1.Chat.ScheduledMessages.Request.ListQuery(channel: channel, latest: latest, oldest: oldest, limit: limit, cursor: cursor))
    }
}
