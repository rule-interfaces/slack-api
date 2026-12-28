public import Slack_Contracts_1
public import Slack_Types

extension Slack.Path.Admin.Apps {
    public struct Restricted: Sendable {
        package let contract: SlackContracts.API
    }
}

extension Slack.Path.Admin.Apps {
    public var restricted: Slack.Path.Admin.Apps.Restricted { .init(contract: contract) }
}

extension Slack.Path.Admin.Apps.Restricted {
    public func list(limit: Int64? = nil, cursor: String? = nil, teamId: String? = nil, enterpriseId: String? = nil) async throws(Slack.Failure) -> SlackContracts1.Admin.Apps.Restricted.Reply.List {
        try await self.contract.admin.apps.restricted.list(SlackContracts1.Admin.Apps.Restricted.Request.ListQuery(limit: limit, cursor: cursor, teamId: teamId, enterpriseId: enterpriseId))
    }
}
