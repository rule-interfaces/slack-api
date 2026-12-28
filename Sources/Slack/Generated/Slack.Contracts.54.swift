public import Slack_Contracts_2
public import Slack_Types

extension Slack.Path {
    public struct Usergroups: Sendable {
        package let contract: SlackContracts.API
    }
}

extension Slack.Path {
    public var usergroups: Slack.Path.Usergroups { .init(contract: contract) }
}

extension Slack.Path.Usergroups {
    public func create(
        name: String,
        channels: String? = nil,
        description: String? = nil,
        handle: String? = nil,
        includeCount: Bool? = nil
    ) async throws(Slack.Failure) -> SlackContracts2.Usergroups.Reply.Create {
        try await self.contract.usergroups.create(SlackContracts2.Usergroups.Request.Create(name: name, channels: channels, description: description, handle: handle, includeCount: includeCount))
    }

    public func disable(usergroup: String, includeCount: Bool? = nil) async throws(Slack.Failure) -> SlackContracts2.Usergroups.Reply.Disable {
        try await self.contract.usergroups.disable(SlackContracts2.Usergroups.Request.Disable(usergroup: usergroup, includeCount: includeCount))
    }

    public func enable(usergroup: String, includeCount: Bool? = nil) async throws(Slack.Failure) -> SlackContracts2.Usergroups.Reply.Enable {
        try await self.contract.usergroups.enable(SlackContracts2.Usergroups.Request.Enable(usergroup: usergroup, includeCount: includeCount))
    }

    public func list(includeUsers: Bool? = nil, includeCount: Bool? = nil, includeDisabled: Bool? = nil) async throws(Slack.Failure) -> SlackContracts2.Usergroups.Reply.List {
        try await self.contract.usergroups.list(SlackContracts2.Usergroups.Request.ListQuery(includeUsers: includeUsers, includeCount: includeCount, includeDisabled: includeDisabled))
    }

    public func update(
        usergroup: String,
        handle: String? = nil,
        description: String? = nil,
        channels: String? = nil,
        includeCount: Bool? = nil,
        name: String? = nil
    ) async throws(Slack.Failure) -> SlackContracts2.Usergroups.Reply.Update {
        try await self.contract.usergroups.update(
            SlackContracts2.Usergroups.Request.Update(usergroup: usergroup, handle: handle, description: description, channels: channels, includeCount: includeCount, name: name)
        )
    }
}
