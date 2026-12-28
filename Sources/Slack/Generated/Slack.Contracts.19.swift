public import Slack_Contracts_1
public import Slack_Types

extension Slack.Path.Admin {
    public struct Usergroups: Sendable {
        package let contract: SlackContracts.API
    }
}

extension Slack.Path.Admin {
    public var usergroups: Slack.Path.Admin.Usergroups { .init(contract: contract) }
}

extension Slack.Path.Admin.Usergroups {
    public func addChannels(usergroupId: String, channelIds: String, teamId: String? = nil) async throws(Slack.Failure) -> SlackContracts1.Admin.Usergroups.Reply.AddChannels {
        try await self.contract.admin.usergroups.addChannels(SlackContracts1.Admin.Usergroups.Request.AddChannels(usergroupId: usergroupId, channelIds: channelIds, teamId: teamId))
    }

    public func addTeams(usergroupId: String, teamIds: String, autoProvision: Bool? = nil) async throws(Slack.Failure) -> SlackContracts1.Admin.Usergroups.Reply.AddTeams {
        try await self.contract.admin.usergroups.addTeams(SlackContracts1.Admin.Usergroups.Request.AddTeams(usergroupId: usergroupId, teamIds: teamIds, autoProvision: autoProvision))
    }

    public func listChannels(usergroupId: String, teamId: String? = nil, includeNumMembers: Bool? = nil) async throws(Slack.Failure) -> SlackContracts1.Admin.Usergroups.Reply.ListChannels {
        try await self.contract.admin.usergroups.listChannels(
            SlackContracts1.Admin.Usergroups.Request.ListChannelsQuery(usergroupId: usergroupId, teamId: teamId, includeNumMembers: includeNumMembers)
        )
    }

    public func removeChannels(usergroupId: String, channelIds: String) async throws(Slack.Failure) -> SlackContracts1.Admin.Usergroups.Reply.RemoveChannels {
        try await self.contract.admin.usergroups.removeChannels(SlackContracts1.Admin.Usergroups.Request.RemoveChannels(usergroupId: usergroupId, channelIds: channelIds))
    }
}
