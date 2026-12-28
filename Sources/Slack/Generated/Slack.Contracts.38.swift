public import Slack_Contracts_2
public import Slack_Types

extension Slack.Path {
    public struct Dnd: Sendable {
        package let contract: SlackContracts.API
    }
}

extension Slack.Path {
    public var dnd: Slack.Path.Dnd { .init(contract: contract) }
}

extension Slack.Path.Dnd {
    public func endDnd() async throws(Slack.Failure) -> SlackContracts2.Dnd.Reply.EndDnd { try await self.contract.dnd.endDnd() }

    public func endSnooze() async throws(Slack.Failure) -> SlackContracts2.Dnd.Reply.EndSnooze { try await self.contract.dnd.endSnooze() }

    public func info(user: String? = nil) async throws(Slack.Failure) -> SlackContracts2.Dnd.Reply.Info { try await self.contract.dnd.info(SlackContracts2.Dnd.Request.InfoQuery(user: user)) }

    public func setSnooze(numMinutes: String) async throws(Slack.Failure) -> SlackContracts2.Dnd.Reply.SetSnooze {
        try await self.contract.dnd.setSnooze(SlackContracts2.Dnd.Request.SetSnooze(numMinutes: numMinutes))
    }

    public func teamInfo(users: String? = nil) async throws(Slack.Failure) -> SlackContracts2.Dnd.Reply.TeamInfo {
        try await self.contract.dnd.teamInfo(SlackContracts2.Dnd.Request.TeamInfoQuery(users: users))
    }
}
