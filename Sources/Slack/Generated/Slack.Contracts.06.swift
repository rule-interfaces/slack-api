public import Slack_Contracts_1
public import Slack_Types

extension Slack.Path.Admin.Apps {
    public struct Requests: Sendable {
        package let contract: SlackContracts.API
    }
}

extension Slack.Path.Admin.Apps {
    public var requests: Slack.Path.Admin.Apps.Requests { .init(contract: contract) }
}

extension Slack.Path.Admin.Apps.Requests {
    public func list(limit: Int64? = nil, cursor: String? = nil, teamId: String? = nil) async throws(Slack.Failure) -> SlackContracts1.Admin.Apps.Requests.Reply.List {
        try await self.contract.admin.apps.requests.list(SlackContracts1.Admin.Apps.Requests.Request.ListQuery(limit: limit, cursor: cursor, teamId: teamId))
    }
}
