public import Slack_Contracts_1
public import Slack_Types

extension Slack.Path {
    public struct Api: Sendable {
        package let contract: SlackContracts.API
    }
}

extension Slack.Path {
    public var api: Slack.Path.Api { .init(contract: contract) }
}

extension Slack.Path.Api {
    public func test(error: String? = nil, foo: String? = nil) async throws(Slack.Failure) -> SlackContracts1.Api.Reply.Test {
        try await self.contract.api.test(SlackContracts1.Api.Request.TestQuery(error: error, foo: foo))
    }
}
