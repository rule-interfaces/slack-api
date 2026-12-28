public import Slack_Contracts_1
public import Slack_Types

extension Slack.Path.Admin.Teams {
    public struct Settings: Sendable {
        package let contract: SlackContracts.API
    }
}

extension Slack.Path.Admin.Teams {
    public var settings: Slack.Path.Admin.Teams.Settings { .init(contract: contract) }
}

extension Slack.Path.Admin.Teams.Settings {
    public func info(teamId: String) async throws(Slack.Failure) -> SlackContracts1.Admin.Teams.Settings.Reply.Info {
        try await self.contract.admin.teams.settings.info(SlackContracts1.Admin.Teams.Settings.Request.InfoQuery(teamId: teamId))
    }

    public func setDefaultChannels(teamId: String, channelIds: String) async throws(Slack.Failure) -> SlackContracts1.Admin.Teams.Settings.Reply.SetDefaultChannels {
        try await self.contract.admin.teams.settings.setDefaultChannels(SlackContracts1.Admin.Teams.Settings.Request.SetDefaultChannels(teamId: teamId, channelIds: channelIds))
    }

    public func setDescription(teamId: String, description: String) async throws(Slack.Failure) -> SlackContracts1.Admin.Teams.Settings.Reply.SetDescription {
        try await self.contract.admin.teams.settings.setDescription(SlackContracts1.Admin.Teams.Settings.Request.SetDescription(teamId: teamId, description: description))
    }

    public func setDiscoverability(teamId: String, discoverability: String) async throws(Slack.Failure) -> SlackContracts1.Admin.Teams.Settings.Reply.SetDiscoverability {
        try await self.contract.admin.teams.settings.setDiscoverability(SlackContracts1.Admin.Teams.Settings.Request.SetDiscoverability(teamId: teamId, discoverability: discoverability))
    }

    public func setIcon(imageUrl: String, teamId: String) async throws(Slack.Failure) -> SlackContracts1.Admin.Teams.Settings.Reply.SetIcon {
        try await self.contract.admin.teams.settings.setIcon(SlackContracts1.Admin.Teams.Settings.Request.SetIcon(imageUrl: imageUrl, teamId: teamId))
    }

    public func setName(teamId: String, name: String) async throws(Slack.Failure) -> SlackContracts1.Admin.Teams.Settings.Reply.SetName {
        try await self.contract.admin.teams.settings.setName(SlackContracts1.Admin.Teams.Settings.Request.SetName(teamId: teamId, name: name))
    }
}
