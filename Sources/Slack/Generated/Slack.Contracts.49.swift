public import Slack_Contracts_2
public import Slack_Types

extension Slack.Path {
    public struct Rtm: Sendable {
        package let contract: SlackContracts.API
    }
}

extension Slack.Path {
    public var rtm: Slack.Path.Rtm { .init(contract: contract) }
}

extension Slack.Path.Rtm {
    public func connect(batchPresenceAware: Bool? = nil, presenceSub: Bool? = nil) async throws(Slack.Failure) -> SlackContracts2.Rtm.Reply.Connect {
        try await self.contract.rtm.connect(SlackContracts2.Rtm.Request.ConnectQuery(batchPresenceAware: batchPresenceAware, presenceSub: presenceSub))
    }
}
