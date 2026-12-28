public import Slack_Contracts_2
public import Slack_Types

extension Slack.Path {
    public struct Users: Sendable {
        package let contract: SlackContracts.API
    }
}

extension Slack.Path {
    public var users: Slack.Path.Users { .init(contract: contract) }
}

extension Slack.Path.Users {
    public func conversations(
        user: String? = nil,
        types: String? = nil,
        excludeArchived: Bool? = nil,
        limit: Int64? = nil,
        cursor: String? = nil
    ) async throws(Slack.Failure) -> SlackContracts2.Users.Reply.Conversations {
        try await self.contract.users.conversations(SlackContracts2.Users.Request.ConversationsQuery(user: user, types: types, excludeArchived: excludeArchived, limit: limit, cursor: cursor))
    }

    public func deletePhoto() async throws(Slack.Failure) -> SlackContracts2.Users.Reply.DeletePhoto { try await self.contract.users.deletePhoto() }

    public func getPresence(user: String? = nil) async throws(Slack.Failure) -> SlackContracts2.Users.Reply.GetPresence {
        try await self.contract.users.getPresence(SlackContracts2.Users.Request.GetPresenceQuery(user: user))
    }

    public func identity() async throws(Slack.Failure) -> SlackContracts2.Users.Reply.Identity { try await self.contract.users.identity() }

    public func info(includeLocale: Bool? = nil, user: String? = nil) async throws(Slack.Failure) -> SlackContracts2.Users.Reply.Info {
        try await self.contract.users.info(SlackContracts2.Users.Request.InfoQuery(includeLocale: includeLocale, user: user))
    }

    public func list(limit: Int64? = nil, cursor: String? = nil, includeLocale: Bool? = nil) async throws(Slack.Failure) -> SlackContracts2.Users.Reply.List {
        try await self.contract.users.list(SlackContracts2.Users.Request.ListQuery(limit: limit, cursor: cursor, includeLocale: includeLocale))
    }

    public func lookupByEmail(email: String) async throws(Slack.Failure) -> SlackContracts2.Users.Reply.LookupByEmail {
        try await self.contract.users.lookupByEmail(SlackContracts2.Users.Request.LookupByEmailQuery(email: email))
    }

    public func setActive() async throws(Slack.Failure) -> SlackContracts2.Users.Reply.SetActive { try await self.contract.users.setActive() }

    public func setPhoto(cropW: String? = nil, cropX: String? = nil, cropY: String? = nil, image: String? = nil) async throws(Slack.Failure) -> SlackContracts2.Users.Reply.SetPhoto {
        try await self.contract.users.setPhoto(SlackContracts2.Users.Request.SetPhoto(cropW: cropW, cropX: cropX, cropY: cropY, image: image))
    }

    public func setPresence(presence: String) async throws(Slack.Failure) -> SlackContracts2.Users.Reply.SetPresence {
        try await self.contract.users.setPresence(SlackContracts2.Users.Request.SetPresence(presence: presence))
    }
}
