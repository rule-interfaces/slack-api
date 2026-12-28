public import Slack_Contracts_1
public import Slack_Types

extension Slack.Path.Admin.Teams {
    public struct Admins: Sendable {
        package let contract: SlackContracts.API
    }
}

extension Slack.Path.Admin.Teams {
    public var admins: Slack.Path.Admin.Teams.Admins { .init(contract: contract) }
}

extension Slack.Path.Admin.Teams.Admins {
    public func list(teamId: String, limit: Int64? = nil, cursor: String? = nil) async throws(Slack.Failure) -> SlackContracts1.Admin.Teams.Admins.Reply.List {
        try await self.contract.admin.teams.admins.list(SlackContracts1.Admin.Teams.Admins.Request.ListQuery(teamId: teamId, limit: limit, cursor: cursor))
    }
}
