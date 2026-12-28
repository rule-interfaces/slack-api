public import Slack_Contracts_1
public import Slack_Types

extension Slack.Path.Admin.Conversations {
    public struct RestrictAccess: Sendable {
        package let contract: SlackContracts.API
    }
}

extension Slack.Path.Admin.Conversations {
    public var restrictAccess: Slack.Path.Admin.Conversations.RestrictAccess { .init(contract: contract) }
}

extension Slack.Path.Admin.Conversations.RestrictAccess {
    public func addGroup(groupId: String, channelId: String, teamId: String? = nil) async throws(Slack.Failure) -> SlackContracts1.Admin.Conversations.RestrictAccess.Reply.AddGroup {
        try await self.contract.admin.conversations.restrictAccess.addGroup(SlackContracts1.Admin.Conversations.RestrictAccess.Request.AddGroup(groupId: groupId, channelId: channelId, teamId: teamId))
    }

    public func listGroups(channelId: String, teamId: String? = nil) async throws(Slack.Failure) -> SlackContracts1.Admin.Conversations.RestrictAccess.Reply.ListGroups {
        try await self.contract.admin.conversations.restrictAccess.listGroups(SlackContracts1.Admin.Conversations.RestrictAccess.Request.ListGroupsQuery(channelId: channelId, teamId: teamId))
    }

    public func removeGroup(teamId: String, groupId: String, channelId: String) async throws(Slack.Failure) -> SlackContracts1.Admin.Conversations.RestrictAccess.Reply.RemoveGroup {
        try await self.contract.admin.conversations.restrictAccess.removeGroup(
            SlackContracts1.Admin.Conversations.RestrictAccess.Request.RemoveGroup(teamId: teamId, groupId: groupId, channelId: channelId)
        )
    }
}
