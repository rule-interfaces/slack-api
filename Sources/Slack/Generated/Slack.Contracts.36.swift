public import Slack_Contracts_2
public import Slack_Types

extension Slack.Path {
    public struct Conversations: Sendable {
        package let contract: SlackContracts.API
    }
}

extension Slack.Path {
    public var conversations: Slack.Path.Conversations { .init(contract: contract) }
}

extension Slack.Path.Conversations {
    public func archive(channel: String? = nil) async throws(Slack.Failure) -> SlackContracts2.Conversations.Reply.Archive {
        try await self.contract.conversations.archive(SlackContracts2.Conversations.Request.Archive(channel: channel))
    }

    public func close(channel: String? = nil) async throws(Slack.Failure) -> SlackContracts2.Conversations.Reply.Close {
        try await self.contract.conversations.close(SlackContracts2.Conversations.Request.Close(channel: channel))
    }

    public func create(name: String? = nil, isPrivate: Bool? = nil) async throws(Slack.Failure) -> SlackContracts2.Conversations.Reply.Create {
        try await self.contract.conversations.create(SlackContracts2.Conversations.Request.Create(name: name, isPrivate: isPrivate))
    }

    public func history(
        channel: String? = nil,
        latest: Double? = nil,
        oldest: Double? = nil,
        inclusive: Bool? = nil,
        limit: Int64? = nil,
        cursor: String? = nil
    ) async throws(Slack.Failure) -> SlackContracts2.Conversations.Reply.History {
        try await self.contract.conversations.history(
            SlackContracts2.Conversations.Request.HistoryQuery(channel: channel, latest: latest, oldest: oldest, inclusive: inclusive, limit: limit, cursor: cursor)
        )
    }

    public func info(channel: String? = nil, includeLocale: Bool? = nil, includeNumMembers: Bool? = nil) async throws(Slack.Failure) -> SlackContracts2.Conversations.Reply.Info {
        try await self.contract.conversations.info(SlackContracts2.Conversations.Request.InfoQuery(channel: channel, includeLocale: includeLocale, includeNumMembers: includeNumMembers))
    }

    public func invite(channel: String? = nil, users: String? = nil) async throws(Slack.Failure) -> SlackContracts2.Conversations.Reply.Invite {
        try await self.contract.conversations.invite(SlackContracts2.Conversations.Request.Invite(channel: channel, users: users))
    }

    public func join(channel: String? = nil) async throws(Slack.Failure) -> SlackContracts2.Conversations.Reply.Join {
        try await self.contract.conversations.join(SlackContracts2.Conversations.Request.Join(channel: channel))
    }

    public func kick(channel: String? = nil, user: String? = nil) async throws(Slack.Failure) -> SlackContracts2.Conversations.Reply.Kick {
        try await self.contract.conversations.kick(SlackContracts2.Conversations.Request.Kick(channel: channel, user: user))
    }

    public func leave(channel: String? = nil) async throws(Slack.Failure) -> SlackContracts2.Conversations.Reply.Leave {
        try await self.contract.conversations.leave(SlackContracts2.Conversations.Request.Leave(channel: channel))
    }

    public func list(excludeArchived: Bool? = nil, types: String? = nil, limit: Int64? = nil, cursor: String? = nil) async throws(Slack.Failure) -> SlackContracts2.Conversations.Reply.List {
        try await self.contract.conversations.list(SlackContracts2.Conversations.Request.ListQuery(excludeArchived: excludeArchived, types: types, limit: limit, cursor: cursor))
    }

    public func mark(channel: String? = nil, ts: Double? = nil) async throws(Slack.Failure) -> SlackContracts2.Conversations.Reply.Mark {
        try await self.contract.conversations.mark(SlackContracts2.Conversations.Request.Mark(channel: channel, ts: ts))
    }

    public func members(channel: String? = nil, limit: Int64? = nil, cursor: String? = nil) async throws(Slack.Failure) -> SlackContracts2.Conversations.Reply.Members {
        try await self.contract.conversations.members(SlackContracts2.Conversations.Request.MembersQuery(channel: channel, limit: limit, cursor: cursor))
    }

    public func open(channel: String? = nil, users: String? = nil, returnIm: Bool? = nil) async throws(Slack.Failure) -> SlackContracts2.Conversations.Reply.Open {
        try await self.contract.conversations.open(SlackContracts2.Conversations.Request.Open(channel: channel, users: users, returnIm: returnIm))
    }

    public func rename(channel: String? = nil, name: String? = nil) async throws(Slack.Failure) -> SlackContracts2.Conversations.Reply.Rename {
        try await self.contract.conversations.rename(SlackContracts2.Conversations.Request.Rename(channel: channel, name: name))
    }

    public func replies(
        channel: String? = nil,
        ts: Double? = nil,
        latest: Double? = nil,
        oldest: Double? = nil,
        inclusive: Bool? = nil,
        limit: Int64? = nil,
        cursor: String? = nil
    ) async throws(Slack.Failure) -> SlackContracts2.Conversations.Reply.Replies {
        try await self.contract.conversations.replies(
            SlackContracts2.Conversations.Request.RepliesQuery(channel: channel, ts: ts, latest: latest, oldest: oldest, inclusive: inclusive, limit: limit, cursor: cursor)
        )
    }

    public func setPurpose(channel: String? = nil, purpose: String? = nil) async throws(Slack.Failure) -> SlackContracts2.Conversations.Reply.SetPurpose {
        try await self.contract.conversations.setPurpose(SlackContracts2.Conversations.Request.SetPurpose(channel: channel, purpose: purpose))
    }

    public func setTopic(channel: String? = nil, topic: String? = nil) async throws(Slack.Failure) -> SlackContracts2.Conversations.Reply.SetTopic {
        try await self.contract.conversations.setTopic(SlackContracts2.Conversations.Request.SetTopic(channel: channel, topic: topic))
    }

    public func unarchive(channel: String? = nil) async throws(Slack.Failure) -> SlackContracts2.Conversations.Reply.Unarchive {
        try await self.contract.conversations.unarchive(SlackContracts2.Conversations.Request.Unarchive(channel: channel))
    }
}
