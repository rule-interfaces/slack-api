public import Slack_Contracts_1
public import Slack_Types

extension Slack.Path.Admin {
    public struct Teams: Sendable {
        package let contract: SlackContracts.API
    }
}

extension Slack.Path.Admin {
    public var teams: Slack.Path.Admin.Teams { .init(contract: contract) }
}

extension Slack.Path.Admin.Teams {
    public func create(
        teamDomain: String,
        teamName: String,
        teamDescription: String? = nil,
        teamDiscoverability: String? = nil
    ) async throws(Slack.Failure) -> SlackContracts1.Admin.Teams.Reply.Create {
        try await self.contract.admin.teams.create(
            SlackContracts1.Admin.Teams.Request.Create(teamDomain: teamDomain, teamName: teamName, teamDescription: teamDescription, teamDiscoverability: teamDiscoverability)
        )
    }

    public func list(limit: Int64? = nil, cursor: String? = nil) async throws(Slack.Failure) -> SlackContracts1.Admin.Teams.Reply.List {
        try await self.contract.admin.teams.list(SlackContracts1.Admin.Teams.Request.ListQuery(limit: limit, cursor: cursor))
    }
}
