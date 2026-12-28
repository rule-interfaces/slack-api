public import Slack_Contracts_2
public import Slack_Types

extension Slack.Path.Oauth {
    public struct V2: Sendable {
        package let contract: SlackContracts.API
    }
}

extension Slack.Path.Oauth {
    public var v2: Slack.Path.Oauth.V2 { .init(contract: contract) }
}

extension Slack.Path.Oauth.V2 {
    public func access(code: String, clientId: String? = nil, clientSecret: String? = nil, redirectUri: String? = nil) async throws(Slack.Failure) -> SlackContracts2.Oauth.V2.Reply.Access {
        try await self.contract.oauth.v2.access(SlackContracts2.Oauth.V2.Request.AccessQuery(code: code, clientId: clientId, clientSecret: clientSecret, redirectUri: redirectUri))
    }
}
