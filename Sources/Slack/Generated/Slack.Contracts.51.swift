public import Slack_Contracts_2
public import Slack_Types

extension Slack.Path {
    public struct Stars: Sendable {
        package let contract: SlackContracts.API
    }
}

extension Slack.Path {
    public var stars: Slack.Path.Stars { .init(contract: contract) }
}

extension Slack.Path.Stars {
    public func add(channel: String? = nil, file: String? = nil, fileComment: String? = nil, timestamp: String? = nil) async throws(Slack.Failure) -> SlackContracts2.Stars.Reply.Add {
        try await self.contract.stars.add(SlackContracts2.Stars.Request.Add(channel: channel, file: file, fileComment: fileComment, timestamp: timestamp))
    }

    public func list(count: String? = nil, page: String? = nil, cursor: String? = nil, limit: Int64? = nil) async throws(Slack.Failure) -> SlackContracts2.Stars.Reply.List {
        try await self.contract.stars.list(SlackContracts2.Stars.Request.ListQuery(count: count, page: page, cursor: cursor, limit: limit))
    }

    public func remove(channel: String? = nil, file: String? = nil, fileComment: String? = nil, timestamp: String? = nil) async throws(Slack.Failure) -> SlackContracts2.Stars.Reply.Remove {
        try await self.contract.stars.remove(SlackContracts2.Stars.Request.Remove(channel: channel, file: file, fileComment: fileComment, timestamp: timestamp))
    }
}
