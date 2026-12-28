public import Slack_Contracts_2
public import Slack_Types

extension Slack.Path {
    public struct Reminders: Sendable {
        package let contract: SlackContracts.API
    }
}

extension Slack.Path {
    public var reminders: Slack.Path.Reminders { .init(contract: contract) }
}

extension Slack.Path.Reminders {
    public func add(text: String, time: String, user: String? = nil) async throws(Slack.Failure) -> SlackContracts2.Reminders.Reply.Add {
        try await self.contract.reminders.add(SlackContracts2.Reminders.Request.Add(text: text, time: time, user: user))
    }

    public func complete(reminder: String? = nil) async throws(Slack.Failure) -> SlackContracts2.Reminders.Reply.Complete {
        try await self.contract.reminders.complete(SlackContracts2.Reminders.Request.Complete(reminder: reminder))
    }

    public func delete(reminder: String? = nil) async throws(Slack.Failure) -> SlackContracts2.Reminders.Reply.Delete {
        try await self.contract.reminders.delete(SlackContracts2.Reminders.Request.Delete(reminder: reminder))
    }

    public func info(reminder: String? = nil) async throws(Slack.Failure) -> SlackContracts2.Reminders.Reply.Info {
        try await self.contract.reminders.info(SlackContracts2.Reminders.Request.InfoQuery(reminder: reminder))
    }

    public func list() async throws(Slack.Failure) -> SlackContracts2.Reminders.Reply.List { try await self.contract.reminders.list() }
}
