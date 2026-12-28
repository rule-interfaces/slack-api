public import Slack_Contracts_2
public import Slack_Types

extension Slack.Path.Team {
    public struct Profile: Sendable {
        package let contract: SlackContracts.API
    }
}

extension Slack.Path.Team {
    public var profile: Slack.Path.Team.Profile { .init(contract: contract) }
}

extension Slack.Path.Team.Profile {
    public func get(visibility: String? = nil) async throws(Slack.Failure) -> SlackContracts2.Team.Profile.Reply.Get {
        try await self.contract.team.profile.get(SlackContracts2.Team.Profile.Request.GetQuery(visibility: visibility))
    }
}
