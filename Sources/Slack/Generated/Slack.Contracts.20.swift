public import Slack_Contracts_1
public import Slack_Types

extension Slack.Path.Admin {
    public struct Users: Sendable {
        package let contract: SlackContracts.API
    }
}

extension Slack.Path.Admin {
    public var users: Slack.Path.Admin.Users { .init(contract: contract) }
}

extension Slack.Path.Admin.Users {
    public func assign(
        teamId: String,
        userId: String,
        isRestricted: Bool? = nil,
        isUltraRestricted: Bool? = nil,
        channelIds: String? = nil
    ) async throws(Slack.Failure) -> SlackContracts1.Admin.Users.Reply.Assign {
        try await self.contract.admin.users.assign(
            SlackContracts1.Admin.Users.Request.Assign(teamId: teamId, userId: userId, isRestricted: isRestricted, isUltraRestricted: isUltraRestricted, channelIds: channelIds)
        )
    }

    public func invite(
        teamId: String,
        email: String,
        channelIds: String,
        customMessage: String? = nil,
        realName: String? = nil,
        resend: Bool? = nil,
        isRestricted: Bool? = nil,
        isUltraRestricted: Bool? = nil,
        guestExpirationTs: String? = nil
    ) async throws(Slack.Failure) -> SlackContracts1.Admin.Users.Reply.Invite {
        try await self.contract.admin.users.invite(
            SlackContracts1.Admin.Users.Request.Invite(
                teamId: teamId,
                email: email,
                channelIds: channelIds,
                customMessage: customMessage,
                realName: realName,
                resend: resend,
                isRestricted: isRestricted,
                isUltraRestricted: isUltraRestricted,
                guestExpirationTs: guestExpirationTs
            )
        )
    }

    public func list(teamId: String, cursor: String? = nil, limit: Int64? = nil) async throws(Slack.Failure) -> SlackContracts1.Admin.Users.Reply.List {
        try await self.contract.admin.users.list(SlackContracts1.Admin.Users.Request.ListQuery(teamId: teamId, cursor: cursor, limit: limit))
    }

    public func remove(teamId: String, userId: String) async throws(Slack.Failure) -> SlackContracts1.Admin.Users.Reply.Remove {
        try await self.contract.admin.users.remove(SlackContracts1.Admin.Users.Request.Remove(teamId: teamId, userId: userId))
    }

    public func setAdmin(teamId: String, userId: String) async throws(Slack.Failure) -> SlackContracts1.Admin.Users.Reply.SetAdmin {
        try await self.contract.admin.users.setAdmin(SlackContracts1.Admin.Users.Request.SetAdmin(teamId: teamId, userId: userId))
    }

    public func setExpiration(teamId: String, userId: String, expirationTs: Int64) async throws(Slack.Failure) -> SlackContracts1.Admin.Users.Reply.SetExpiration {
        try await self.contract.admin.users.setExpiration(SlackContracts1.Admin.Users.Request.SetExpiration(teamId: teamId, userId: userId, expirationTs: expirationTs))
    }

    public func setOwner(teamId: String, userId: String) async throws(Slack.Failure) -> SlackContracts1.Admin.Users.Reply.SetOwner {
        try await self.contract.admin.users.setOwner(SlackContracts1.Admin.Users.Request.SetOwner(teamId: teamId, userId: userId))
    }

    public func setRegular(teamId: String, userId: String) async throws(Slack.Failure) -> SlackContracts1.Admin.Users.Reply.SetRegular {
        try await self.contract.admin.users.setRegular(SlackContracts1.Admin.Users.Request.SetRegular(teamId: teamId, userId: userId))
    }
}
