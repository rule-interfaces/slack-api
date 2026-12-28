public import Slack_Contracts_2
public import Slack_Types

extension Slack.Path.Usergroups {
    public struct Users: Sendable {
        package let contract: SlackContracts.API
    }
}

extension Slack.Path.Usergroups {
    public var users: Slack.Path.Usergroups.Users { .init(contract: contract) }
}

extension Slack.Path.Usergroups.Users {
    public func list(usergroup: String, includeDisabled: Bool? = nil) async throws(Slack.Failure) -> SlackContracts2.Usergroups.Users.Reply.List {
        try await self.contract.usergroups.users.list(SlackContracts2.Usergroups.Users.Request.ListQuery(usergroup: usergroup, includeDisabled: includeDisabled))
    }

    public func update(usergroup: String, users: String, includeCount: Bool? = nil) async throws(Slack.Failure) -> SlackContracts2.Usergroups.Users.Reply.Update {
        try await self.contract.usergroups.users.update(SlackContracts2.Usergroups.Users.Request.Update(usergroup: usergroup, users: users, includeCount: includeCount))
    }
}
