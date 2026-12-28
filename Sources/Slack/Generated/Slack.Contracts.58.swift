public import Slack_Contracts_2
public import Slack_Types

extension Slack.Path {
    public struct Views: Sendable {
        package let contract: SlackContracts.API
    }
}

extension Slack.Path {
    public var views: Slack.Path.Views { .init(contract: contract) }
}

extension Slack.Path.Views {
    public func open(triggerId: String, view: String) async throws(Slack.Failure) -> SlackContracts2.Views.Reply.Open {
        try await self.contract.views.open(SlackContracts2.Views.Request.OpenQuery(triggerId: triggerId, view: view))
    }

    public func publish(userId: String, view: String, hash: String? = nil) async throws(Slack.Failure) -> SlackContracts2.Views.Reply.Publish {
        try await self.contract.views.publish(SlackContracts2.Views.Request.PublishQuery(userId: userId, view: view, hash: hash))
    }

    public func push(triggerId: String, view: String) async throws(Slack.Failure) -> SlackContracts2.Views.Reply.Push {
        try await self.contract.views.push(SlackContracts2.Views.Request.PushQuery(triggerId: triggerId, view: view))
    }

    public func update(viewId: String? = nil, externalId: String? = nil, view: String? = nil, hash: String? = nil) async throws(Slack.Failure) -> SlackContracts2.Views.Reply.Update {
        try await self.contract.views.update(SlackContracts2.Views.Request.UpdateQuery(viewId: viewId, externalId: externalId, view: view, hash: hash))
    }
}
