public import Slack_Contracts_1
public import Slack_Types

extension Slack.Path.Apps.Permissions {
    public struct Resources: Sendable {
        package let contract: SlackContracts.API
    }
}

extension Slack.Path.Apps.Permissions {
    public var resources: Slack.Path.Apps.Permissions.Resources { .init(contract: contract) }
}

extension Slack.Path.Apps.Permissions.Resources {
    public func list(cursor: String? = nil, limit: Int64? = nil) async throws(Slack.Failure) -> SlackContracts1.Apps.Permissions.Resources.Reply.List {
        try await self.contract.apps.permissions.resources.list(SlackContracts1.Apps.Permissions.Resources.Request.ListQuery(cursor: cursor, limit: limit))
    }
}
