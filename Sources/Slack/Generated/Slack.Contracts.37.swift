public import Slack_Contracts_2
public import Slack_Types

extension Slack.Path {
    public struct Dialog: Sendable {
        package let contract: SlackContracts.API
    }
}

extension Slack.Path {
    public var dialog: Slack.Path.Dialog { .init(contract: contract) }
}

extension Slack.Path.Dialog {
    public func open(dialog: String, triggerId: String) async throws(Slack.Failure) -> SlackContracts2.Dialog.Reply.Open {
        try await self.contract.dialog.open(SlackContracts2.Dialog.Request.OpenQuery(dialog: dialog, triggerId: triggerId))
    }
}
