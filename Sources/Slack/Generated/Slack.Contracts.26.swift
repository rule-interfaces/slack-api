public import Slack_Contracts_1
public import Slack_Types

extension Slack.Path.Apps {
    public struct Permissions: Sendable {
        package let contract: SlackContracts.API
    }
}

extension Slack.Path.Apps {
    public var permissions: Slack.Path.Apps.Permissions { .init(contract: contract) }
}

extension Slack.Path.Apps.Permissions {
    public func info() async throws(Slack.Failure) -> SlackContracts1.Apps.Permissions.Reply.Info { try await self.contract.apps.permissions.info() }

    public func request(scopes: String, triggerId: String) async throws(Slack.Failure) -> SlackContracts1.Apps.Permissions.Reply.Request {
        try await self.contract.apps.permissions.request(SlackContracts1.Apps.Permissions.RequestValues.RequestQuery(scopes: scopes, triggerId: triggerId))
    }
}
