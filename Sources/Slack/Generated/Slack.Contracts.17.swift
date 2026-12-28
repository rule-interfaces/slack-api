public import Slack_Contracts_1
public import Slack_Types

extension Slack.Path.Admin.Teams {
    public struct Owners: Sendable {
        package let contract: SlackContracts.API
    }
}

extension Slack.Path.Admin.Teams {
    public var owners: Slack.Path.Admin.Teams.Owners { .init(contract: contract) }
}

extension Slack.Path.Admin.Teams.Owners {
    public func list(teamId: String, limit: Int64? = nil, cursor: String? = nil) async throws(Slack.Failure) -> SlackContracts1.Admin.Teams.Owners.Reply.List {
        try await self.contract.admin.teams.owners.list(SlackContracts1.Admin.Teams.Owners.Request.ListQuery(teamId: teamId, limit: limit, cursor: cursor))
    }
}
