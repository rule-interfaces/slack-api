public import Slack_Contracts_1
public import Slack_Types

extension Slack.Path {
    public struct Auth: Sendable {
        package let contract: SlackContracts.API
    }
}

extension Slack.Path {
    public var auth: Slack.Path.Auth { .init(contract: contract) }
}

extension Slack.Path.Auth {
    public func revoke(test: Bool? = nil) async throws(Slack.Failure) -> SlackContracts1.Auth.Reply.Revoke {
        try await self.contract.auth.revoke(SlackContracts1.Auth.Request.RevokeQuery(test: test))
    }

    public func test() async throws(Slack.Failure) -> SlackContracts1.Auth.Reply.Test { try await self.contract.auth.test() }
}
