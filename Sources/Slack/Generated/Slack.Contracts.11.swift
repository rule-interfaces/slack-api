public import Slack_Contracts_1
public import Slack_Types

extension Slack.Path.Admin {
    public struct Emoji: Sendable {
        package let contract: SlackContracts.API
    }
}

extension Slack.Path.Admin {
    public var emoji: Slack.Path.Admin.Emoji { .init(contract: contract) }
}

extension Slack.Path.Admin.Emoji {
    public func add(name: String, url: String) async throws(Slack.Failure) -> SlackContracts1.Admin.Emoji.Reply.Add {
        try await self.contract.admin.emoji.add(SlackContracts1.Admin.Emoji.Request.Add(name: name, url: url))
    }

    public func addAlias(name: String, aliasFor: String) async throws(Slack.Failure) -> SlackContracts1.Admin.Emoji.Reply.AddAlias {
        try await self.contract.admin.emoji.addAlias(SlackContracts1.Admin.Emoji.Request.AddAlias(name: name, aliasFor: aliasFor))
    }

    public func list(cursor: String? = nil, limit: Int64? = nil) async throws(Slack.Failure) -> SlackContracts1.Admin.Emoji.Reply.List {
        try await self.contract.admin.emoji.list(SlackContracts1.Admin.Emoji.Request.ListQuery(cursor: cursor, limit: limit))
    }

    public func remove(name: String) async throws(Slack.Failure) -> SlackContracts1.Admin.Emoji.Reply.Remove {
        try await self.contract.admin.emoji.remove(SlackContracts1.Admin.Emoji.Request.Remove(name: name))
    }

    public func rename(name: String, newName: String) async throws(Slack.Failure) -> SlackContracts1.Admin.Emoji.Reply.Rename {
        try await self.contract.admin.emoji.rename(SlackContracts1.Admin.Emoji.Request.Rename(name: name, newName: newName))
    }
}
