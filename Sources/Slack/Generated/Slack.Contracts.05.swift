public import Slack_Contracts_1
public import Slack_Types

extension Slack.Path.Admin.Apps {
    public struct Approved: Sendable {
        package let contract: SlackContracts.API
    }
}

extension Slack.Path.Admin.Apps {
    public var approved: Slack.Path.Admin.Apps.Approved { .init(contract: contract) }
}

extension Slack.Path.Admin.Apps.Approved {
    public func list(limit: Int64? = nil, cursor: String? = nil, teamId: String? = nil, enterpriseId: String? = nil) async throws(Slack.Failure) -> SlackContracts1.Admin.Apps.Approved.Reply.List {
        try await self.contract.admin.apps.approved.list(SlackContracts1.Admin.Apps.Approved.Request.ListQuery(limit: limit, cursor: cursor, teamId: teamId, enterpriseId: enterpriseId))
    }
}
