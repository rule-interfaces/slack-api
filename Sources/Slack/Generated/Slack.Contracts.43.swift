public import Slack_Contracts_2
public import Slack_Types

extension Slack.Path {
    public struct Migration: Sendable {
        package let contract: SlackContracts.API
    }
}

extension Slack.Path {
    public var migration: Slack.Path.Migration { .init(contract: contract) }
}

extension Slack.Path.Migration {
    public func exchange(users: String, teamId: String? = nil, toOld: Bool? = nil) async throws(Slack.Failure) -> SlackContracts2.Migration.Reply.Exchange {
        try await self.contract.migration.exchange(SlackContracts2.Migration.Request.ExchangeQuery(users: users, teamId: teamId, toOld: toOld))
    }
}
