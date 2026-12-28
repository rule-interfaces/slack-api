public import Slack_Contracts_1
public import Slack_Types

extension Slack.Path {
    public struct Bots: Sendable {
        package let contract: SlackContracts.API
    }
}

extension Slack.Path {
    public var bots: Slack.Path.Bots { .init(contract: contract) }
}

extension Slack.Path.Bots {
    public func info(bot: String? = nil) async throws(Slack.Failure) -> SlackContracts1.Bots.Reply.Info { try await self.contract.bots.info(SlackContracts1.Bots.Request.InfoQuery(bot: bot)) }
}
