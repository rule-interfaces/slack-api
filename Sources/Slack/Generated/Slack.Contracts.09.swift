public import Slack_Contracts_1
public import Slack_Types

extension Slack.Path.Admin.Conversations {
    public struct Ekm: Sendable {
        package let contract: SlackContracts.API
    }
}

extension Slack.Path.Admin.Conversations {
    public var ekm: Slack.Path.Admin.Conversations.Ekm { .init(contract: contract) }
}

extension Slack.Path.Admin.Conversations.Ekm {
    public func listOriginalConnectedChannelInfo(
        channelIds: String? = nil,
        teamIds: String? = nil,
        limit: Int64? = nil,
        cursor: String? = nil
    ) async throws(Slack.Failure) -> SlackContracts1.Admin.Conversations.Ekm.Reply.ListOriginalConnectedChannelInfo {
        try await self.contract.admin.conversations.ekm.listOriginalConnectedChannelInfo(
            SlackContracts1.Admin.Conversations.Ekm.Request.ListOriginalConnectedChannelInfoQuery(channelIds: channelIds, teamIds: teamIds, limit: limit, cursor: cursor)
        )
    }
}
