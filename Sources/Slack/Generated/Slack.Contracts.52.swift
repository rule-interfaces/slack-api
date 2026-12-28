public import Slack_Contracts_2
public import Slack_Types

extension Slack.Path {
    public struct Team: Sendable {
        package let contract: SlackContracts.API
    }
}

extension Slack.Path {
    public var team: Slack.Path.Team { .init(contract: contract) }
}

extension Slack.Path.Team {
    public func accessLogs(before: String? = nil, count: String? = nil, page: String? = nil) async throws(Slack.Failure) -> SlackContracts2.Team.Reply.AccessLogs {
        try await self.contract.team.accessLogs(SlackContracts2.Team.Request.AccessLogsQuery(before: before, count: count, page: page))
    }

    public func billableInfo(user: String? = nil) async throws(Slack.Failure) -> SlackContracts2.Team.Reply.BillableInfo {
        try await self.contract.team.billableInfo(SlackContracts2.Team.Request.BillableInfoQuery(user: user))
    }

    public func info(team: String? = nil) async throws(Slack.Failure) -> SlackContracts2.Team.Reply.Info { try await self.contract.team.info(SlackContracts2.Team.Request.InfoQuery(team: team)) }

    public func integrationLogs(
        appId: String? = nil,
        changeType: String? = nil,
        count: String? = nil,
        page: String? = nil,
        serviceId: String? = nil,
        user: String? = nil
    ) async throws(Slack.Failure) -> SlackContracts2.Team.Reply.IntegrationLogs {
        try await self.contract.team.integrationLogs(
            SlackContracts2.Team.Request.IntegrationLogsQuery(appId: appId, changeType: changeType, count: count, page: page, serviceId: serviceId, user: user)
        )
    }
}
