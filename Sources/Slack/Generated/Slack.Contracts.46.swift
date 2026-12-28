public import Slack_Contracts_2
public import Slack_Types

extension Slack.Path {
    public struct Pins: Sendable {
        package let contract: SlackContracts.API
    }
}

extension Slack.Path {
    public var pins: Slack.Path.Pins { .init(contract: contract) }
}

extension Slack.Path.Pins {
    public func add(channel: String, timestamp: String? = nil) async throws(Slack.Failure) -> SlackContracts2.Pins.Reply.Add {
        try await self.contract.pins.add(SlackContracts2.Pins.Request.Add(channel: channel, timestamp: timestamp))
    }

    public func list(channel: String) async throws(Slack.Failure) -> SlackContracts2.Pins.Reply.List { try await self.contract.pins.list(SlackContracts2.Pins.Request.ListQuery(channel: channel)) }

    public func remove(channel: String, timestamp: String? = nil) async throws(Slack.Failure) -> SlackContracts2.Pins.Reply.Remove {
        try await self.contract.pins.remove(SlackContracts2.Pins.Request.Remove(channel: channel, timestamp: timestamp))
    }
}
