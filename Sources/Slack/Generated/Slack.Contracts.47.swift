public import Slack_Contracts_2
public import Slack_Types

extension Slack.Path {
    public struct Reactions: Sendable {
        package let contract: SlackContracts.API
    }
}

extension Slack.Path {
    public var reactions: Slack.Path.Reactions { .init(contract: contract) }
}

extension Slack.Path.Reactions {
    public func add(channel: String, name: String, timestamp: String) async throws(Slack.Failure) -> SlackContracts2.Reactions.Reply.Add {
        try await self.contract.reactions.add(SlackContracts2.Reactions.Request.Add(channel: channel, name: name, timestamp: timestamp))
    }

    public func get(
        channel: String? = nil,
        file: String? = nil,
        fileComment: String? = nil,
        full: Bool? = nil,
        timestamp: String? = nil
    ) async throws(Slack.Failure) -> SlackContracts2.Reactions.Reply.Get {
        try await self.contract.reactions.get(SlackContracts2.Reactions.Request.GetQuery(channel: channel, file: file, fileComment: fileComment, full: full, timestamp: timestamp))
    }

    public func list(
        user: String? = nil,
        full: Bool? = nil,
        count: Int64? = nil,
        page: Int64? = nil,
        cursor: String? = nil,
        limit: Int64? = nil
    ) async throws(Slack.Failure) -> SlackContracts2.Reactions.Reply.List {
        try await self.contract.reactions.list(SlackContracts2.Reactions.Request.ListQuery(user: user, full: full, count: count, page: page, cursor: cursor, limit: limit))
    }

    public func remove(
        name: String,
        file: String? = nil,
        fileComment: String? = nil,
        channel: String? = nil,
        timestamp: String? = nil
    ) async throws(Slack.Failure) -> SlackContracts2.Reactions.Reply.Remove {
        try await self.contract.reactions.remove(SlackContracts2.Reactions.Request.Remove(name: name, file: file, fileComment: fileComment, channel: channel, timestamp: timestamp))
    }
}
