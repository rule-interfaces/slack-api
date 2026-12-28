public import Slack_Contracts_1
public import Slack_Types

extension Slack.Path.Admin.Users {
    public struct Session: Sendable {
        package let contract: SlackContracts.API
    }
}

extension Slack.Path.Admin.Users {
    public var session: Slack.Path.Admin.Users.Session { .init(contract: contract) }
}

extension Slack.Path.Admin.Users.Session {
    public func invalidate(teamId: String, sessionId: Int64) async throws(Slack.Failure) -> SlackContracts1.Admin.Users.Session.Reply.Invalidate {
        try await self.contract.admin.users.session.invalidate(SlackContracts1.Admin.Users.Session.Request.Invalidate(teamId: teamId, sessionId: sessionId))
    }

    public func reset(userId: String, mobileOnly: Bool? = nil, webOnly: Bool? = nil) async throws(Slack.Failure) -> SlackContracts1.Admin.Users.Session.Reply.Reset {
        try await self.contract.admin.users.session.reset(SlackContracts1.Admin.Users.Session.Request.Reset(userId: userId, mobileOnly: mobileOnly, webOnly: webOnly))
    }
}
