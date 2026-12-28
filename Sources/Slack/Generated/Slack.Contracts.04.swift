public import Slack_Contracts_1
public import Slack_Types

extension Slack.Path.Admin {
    public struct Apps: Sendable {
        package let contract: SlackContracts.API
    }
}

extension Slack.Path.Admin {
    public var apps: Slack.Path.Admin.Apps { .init(contract: contract) }
}

extension Slack.Path.Admin.Apps {
    public func approve(appId: String? = nil, requestId: String? = nil, teamId: String? = nil) async throws(Slack.Failure) -> SlackContracts1.Admin.Apps.Reply.Approve {
        try await self.contract.admin.apps.approve(SlackContracts1.Admin.Apps.Request.Approve(appId: appId, requestId: requestId, teamId: teamId))
    }

    public func restrict(appId: String? = nil, requestId: String? = nil, teamId: String? = nil) async throws(Slack.Failure) -> SlackContracts1.Admin.Apps.Reply.Restrict {
        try await self.contract.admin.apps.restrict(SlackContracts1.Admin.Apps.Request.Restrict(appId: appId, requestId: requestId, teamId: teamId))
    }
}
