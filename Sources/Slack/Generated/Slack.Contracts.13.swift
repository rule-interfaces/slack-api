public import Slack_Contracts_1
public import Slack_Types

extension Slack.Path.Admin.InviteRequests {
    public struct Approved: Sendable {
        package let contract: SlackContracts.API
    }
}

extension Slack.Path.Admin.InviteRequests {
    public var approved: Slack.Path.Admin.InviteRequests.Approved { .init(contract: contract) }
}

extension Slack.Path.Admin.InviteRequests.Approved {
    public func list(teamId: String? = nil, cursor: String? = nil, limit: Int64? = nil) async throws(Slack.Failure) -> SlackContracts1.Admin.InviteRequests.Approved.Reply.List {
        try await self.contract.admin.inviteRequests.approved.list(SlackContracts1.Admin.InviteRequests.Approved.Request.ListQuery(teamId: teamId, cursor: cursor, limit: limit))
    }
}
