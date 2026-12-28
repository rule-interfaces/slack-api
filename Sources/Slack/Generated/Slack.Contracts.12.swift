public import Slack_Contracts_1
public import Slack_Types

extension Slack.Path.Admin {
    public struct InviteRequests: Sendable {
        package let contract: SlackContracts.API
    }
}

extension Slack.Path.Admin {
    public var inviteRequests: Slack.Path.Admin.InviteRequests { .init(contract: contract) }
}

extension Slack.Path.Admin.InviteRequests {
    public func approve(inviteRequestId: String, teamId: String? = nil) async throws(Slack.Failure) -> SlackContracts1.Admin.InviteRequests.Reply.Approve {
        try await self.contract.admin.inviteRequests.approve(SlackContracts1.Admin.InviteRequests.Request.Approve(inviteRequestId: inviteRequestId, teamId: teamId))
    }

    public func deny(inviteRequestId: String, teamId: String? = nil) async throws(Slack.Failure) -> SlackContracts1.Admin.InviteRequests.Reply.Deny {
        try await self.contract.admin.inviteRequests.deny(SlackContracts1.Admin.InviteRequests.Request.Deny(inviteRequestId: inviteRequestId, teamId: teamId))
    }

    public func list(teamId: String? = nil, cursor: String? = nil, limit: Int64? = nil) async throws(Slack.Failure) -> SlackContracts1.Admin.InviteRequests.Reply.List {
        try await self.contract.admin.inviteRequests.list(SlackContracts1.Admin.InviteRequests.Request.ListQuery(teamId: teamId, cursor: cursor, limit: limit))
    }
}
