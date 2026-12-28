public import Slack_Contracts_1
public import Slack_Types

extension Slack.Path.Apps.Permissions {
    public struct Users: Sendable {
        package let contract: SlackContracts.API
    }
}

extension Slack.Path.Apps.Permissions {
    public var users: Slack.Path.Apps.Permissions.Users { .init(contract: contract) }
}

extension Slack.Path.Apps.Permissions.Users {
    public func list(cursor: String? = nil, limit: Int64? = nil) async throws(Slack.Failure) -> SlackContracts1.Apps.Permissions.Users.Reply.List {
        try await self.contract.apps.permissions.users.list(SlackContracts1.Apps.Permissions.Users.RequestValues.ListQuery(cursor: cursor, limit: limit))
    }

    public func request(scopes: String, triggerId: String, user: String) async throws(Slack.Failure) -> SlackContracts1.Apps.Permissions.Users.Reply.Request {
        try await self.contract.apps.permissions.users.request(SlackContracts1.Apps.Permissions.Users.RequestValues.RequestQuery(scopes: scopes, triggerId: triggerId, user: user))
    }
}
