public import Slack_Contracts_1
public import Slack_Types

extension Slack.Path.Apps.Event {
    public struct Authorizations: Sendable {
        package let contract: SlackContracts.API
    }
}

extension Slack.Path.Apps.Event {
    public var authorizations: Slack.Path.Apps.Event.Authorizations { .init(contract: contract) }
}

extension Slack.Path.Apps.Event.Authorizations {
    public func list(eventContext: String, cursor: String? = nil, limit: Int64? = nil) async throws(Slack.Failure) -> SlackContracts1.Apps.Event.Authorizations.Reply.List {
        try await self.contract.apps.event.authorizations.list(SlackContracts1.Apps.Event.Authorizations.Request.ListQuery(eventContext: eventContext, cursor: cursor, limit: limit))
    }
}
