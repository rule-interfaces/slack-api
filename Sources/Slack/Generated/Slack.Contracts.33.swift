public import Slack_Contracts_1
public import Slack_Types

extension Slack.Path.Calls {
    public struct Participants: Sendable {
        package let contract: SlackContracts.API
    }
}

extension Slack.Path.Calls {
    public var participants: Slack.Path.Calls.Participants { .init(contract: contract) }
}

extension Slack.Path.Calls.Participants {
    public func add(id: String, users: String) async throws(Slack.Failure) -> SlackContracts1.Calls.Participants.Reply.Add {
        try await self.contract.calls.participants.add(SlackContracts1.Calls.Participants.Request.Add(id: id, users: users))
    }

    public func remove(id: String, users: String) async throws(Slack.Failure) -> SlackContracts1.Calls.Participants.Reply.Remove {
        try await self.contract.calls.participants.remove(SlackContracts1.Calls.Participants.Request.Remove(id: id, users: users))
    }
}
