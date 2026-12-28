public import Slack_Contracts_2
public import Slack_Types

extension Slack.Path.Users {
    public struct Profile: Sendable {
        package let contract: SlackContracts.API
    }
}

extension Slack.Path.Users {
    public var profile: Slack.Path.Users.Profile { .init(contract: contract) }
}

extension Slack.Path.Users.Profile {
    public func get(includeLabels: Bool? = nil, user: String? = nil) async throws(Slack.Failure) -> SlackContracts2.Users.Profile.Reply.Get {
        try await self.contract.users.profile.get(SlackContracts2.Users.Profile.Request.GetQuery(includeLabels: includeLabels, user: user))
    }

    public func set(name: String? = nil, profile: String? = nil, user: String? = nil, value: String? = nil) async throws(Slack.Failure) -> SlackContracts2.Users.Profile.Reply.Set {
        try await self.contract.users.profile.set(SlackContracts2.Users.Profile.Request.Set(name: name, profile: profile, user: user, value: value))
    }
}
