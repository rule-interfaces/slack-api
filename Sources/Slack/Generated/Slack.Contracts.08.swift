public import Slack_Contracts_1
public import Slack_Types

extension Slack.Path.Admin {
    public struct Conversations: Sendable {
        package let contract: SlackContracts.API
    }
}

extension Slack.Path.Admin {
    public var conversations: Slack.Path.Admin.Conversations { .init(contract: contract) }
}

extension Slack.Path.Admin.Conversations {
    public func archive(channelId: String) async throws(Slack.Failure) -> SlackContracts1.Admin.Conversations.Reply.Archive {
        try await self.contract.admin.conversations.archive(SlackContracts1.Admin.Conversations.Request.Archive(channelId: channelId))
    }

    public func convertToPrivate(channelId: String) async throws(Slack.Failure) -> SlackContracts1.Admin.Conversations.Reply.ConvertToPrivate {
        try await self.contract.admin.conversations.convertToPrivate(SlackContracts1.Admin.Conversations.Request.ConvertToPrivate(channelId: channelId))
    }

    public func create(
        name: String,
        isPrivate: Bool,
        description: String? = nil,
        orgWide: Bool? = nil,
        teamId: String? = nil
    ) async throws(Slack.Failure) -> SlackContracts1.Admin.Conversations.Reply.Create {
        try await self.contract.admin.conversations.create(
            SlackContracts1.Admin.Conversations.Request.Create(name: name, isPrivate: isPrivate, description: description, orgWide: orgWide, teamId: teamId)
        )
    }

    public func delete(channelId: String) async throws(Slack.Failure) -> SlackContracts1.Admin.Conversations.Reply.Delete {
        try await self.contract.admin.conversations.delete(SlackContracts1.Admin.Conversations.Request.Delete(channelId: channelId))
    }

    public func disconnectShared(channelId: String, leavingTeamIds: String? = nil) async throws(Slack.Failure) -> SlackContracts1.Admin.Conversations.Reply.DisconnectShared {
        try await self.contract.admin.conversations.disconnectShared(SlackContracts1.Admin.Conversations.Request.DisconnectShared(channelId: channelId, leavingTeamIds: leavingTeamIds))
    }

    public func getConversationPrefs(channelId: String) async throws(Slack.Failure) -> SlackContracts1.Admin.Conversations.Reply.GetConversationPrefs {
        try await self.contract.admin.conversations.getConversationPrefs(SlackContracts1.Admin.Conversations.Request.GetConversationPrefsQuery(channelId: channelId))
    }

    public func getTeams(channelId: String, cursor: String? = nil, limit: Int64? = nil) async throws(Slack.Failure) -> SlackContracts1.Admin.Conversations.Reply.GetTeams {
        try await self.contract.admin.conversations.getTeams(SlackContracts1.Admin.Conversations.Request.GetTeamsQuery(channelId: channelId, cursor: cursor, limit: limit))
    }

    public func invite(userIds: String, channelId: String) async throws(Slack.Failure) -> SlackContracts1.Admin.Conversations.Reply.Invite {
        try await self.contract.admin.conversations.invite(SlackContracts1.Admin.Conversations.Request.Invite(userIds: userIds, channelId: channelId))
    }

    public func rename(channelId: String, name: String) async throws(Slack.Failure) -> SlackContracts1.Admin.Conversations.Reply.Rename {
        try await self.contract.admin.conversations.rename(SlackContracts1.Admin.Conversations.Request.Rename(channelId: channelId, name: name))
    }

    public func search(
        teamIds: String? = nil,
        query: String? = nil,
        limit: Int64? = nil,
        cursor: String? = nil,
        searchChannelTypes: String? = nil,
        sort: String? = nil,
        sortDir: String? = nil
    ) async throws(Slack.Failure) -> SlackContracts1.Admin.Conversations.Reply.Search {
        try await self.contract.admin.conversations.search(
            SlackContracts1.Admin.Conversations.Request.SearchQuery(teamIds: teamIds, query: query, limit: limit, cursor: cursor, searchChannelTypes: searchChannelTypes, sort: sort, sortDir: sortDir)
        )
    }

    public func setConversationPrefs(channelId: String, prefs: String) async throws(Slack.Failure) -> SlackContracts1.Admin.Conversations.Reply.SetConversationPrefs {
        try await self.contract.admin.conversations.setConversationPrefs(SlackContracts1.Admin.Conversations.Request.SetConversationPrefs(channelId: channelId, prefs: prefs))
    }

    public func setTeams(
        channelId: String,
        teamId: String? = nil,
        targetTeamIds: String? = nil,
        orgChannel: Bool? = nil
    ) async throws(Slack.Failure) -> SlackContracts1.Admin.Conversations.Reply.SetTeams {
        try await self.contract.admin.conversations.setTeams(
            SlackContracts1.Admin.Conversations.Request.SetTeams(channelId: channelId, teamId: teamId, targetTeamIds: targetTeamIds, orgChannel: orgChannel)
        )
    }

    public func unarchive(channelId: String) async throws(Slack.Failure) -> SlackContracts1.Admin.Conversations.Reply.Unarchive {
        try await self.contract.admin.conversations.unarchive(SlackContracts1.Admin.Conversations.Request.Unarchive(channelId: channelId))
    }
}
