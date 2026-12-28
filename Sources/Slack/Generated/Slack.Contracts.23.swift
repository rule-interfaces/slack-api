public import Slack_Contracts_1
public import Slack_Types

extension Slack.Path {
    public struct Apps: Sendable {
        package let contract: SlackContracts.API
    }
}

extension Slack.Path {
    public var apps: Slack.Path.Apps { .init(contract: contract) }
}

extension Slack.Path.Apps {
    public func uninstall(clientId: String? = nil, clientSecret: String? = nil) async throws(Slack.Failure) -> SlackContracts1.Apps.Reply.Uninstall {
        try await self.contract.apps.uninstall(SlackContracts1.Apps.Request.UninstallQuery(clientId: clientId, clientSecret: clientSecret))
    }
}
