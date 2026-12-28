public import Slack_Contracts_1
public import Slack_Types

extension Slack.Path.Admin.InviteRequests {
    public struct Denied: Sendable {
        package let contract: SlackContracts.API
    }
}

extension Slack.Path.Admin.InviteRequests {
    public var denied: Slack.Path.Admin.InviteRequests.Denied { .init(contract: contract) }
}

extension Slack.Path.Admin.InviteRequests.Denied {
    public func list(teamId: String? = nil, cursor: String? = nil, limit: Int64? = nil) async throws(Slack.Failure) -> SlackContracts1.Admin.InviteRequests.Denied.Reply.List {
        try await self.contract.admin.inviteRequests.denied.list(SlackContracts1.Admin.InviteRequests.Denied.Request.ListQuery(teamId: teamId, cursor: cursor, limit: limit))
    }
}
