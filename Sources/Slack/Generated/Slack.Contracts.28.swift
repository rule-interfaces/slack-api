public import Slack_Contracts_1
public import Slack_Types

extension Slack.Path.Apps.Permissions {
    public struct Scopes: Sendable {
        package let contract: SlackContracts.API
    }
}

extension Slack.Path.Apps.Permissions {
    public var scopes: Slack.Path.Apps.Permissions.Scopes { .init(contract: contract) }
}

extension Slack.Path.Apps.Permissions.Scopes {
    public func list() async throws(Slack.Failure) -> SlackContracts1.Apps.Permissions.Scopes.Reply.List { try await self.contract.apps.permissions.scopes.list() }
}
