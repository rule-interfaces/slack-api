public import Slack_Contracts_2
public import Slack_Types

extension Slack.Path {
    public struct Oauth: Sendable {
        package let contract: SlackContracts.API
    }
}

extension Slack.Path {
    public var oauth: Slack.Path.Oauth { .init(contract: contract) }
}

extension Slack.Path.Oauth {
    public func access(
        clientId: String? = nil,
        clientSecret: String? = nil,
        code: String? = nil,
        redirectUri: String? = nil,
        singleChannel: Bool? = nil
    ) async throws(Slack.Failure) -> SlackContracts2.Oauth.Reply.Access {
        try await self.contract.oauth.access(
            SlackContracts2.Oauth.Request.AccessQuery(clientId: clientId, clientSecret: clientSecret, code: code, redirectUri: redirectUri, singleChannel: singleChannel)
        )
    }

    public func token(
        clientId: String? = nil,
        clientSecret: String? = nil,
        code: String? = nil,
        redirectUri: String? = nil,
        singleChannel: Bool? = nil
    ) async throws(Slack.Failure) -> SlackContracts2.Oauth.Reply.Token {
        try await self.contract.oauth.token(
            SlackContracts2.Oauth.Request.TokenQuery(clientId: clientId, clientSecret: clientSecret, code: code, redirectUri: redirectUri, singleChannel: singleChannel)
        )
    }
}
