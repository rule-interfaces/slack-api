public import Slack_Contracts_2
public import Slack_Types

extension Slack.Path {
    public struct Search: Sendable {
        package let contract: SlackContracts.API
    }
}

extension Slack.Path {
    public var search: Slack.Path.Search { .init(contract: contract) }
}

extension Slack.Path.Search {
    public func messages(
        query: String,
        count: Int64? = nil,
        highlight: Bool? = nil,
        page: Int64? = nil,
        sort: String? = nil,
        sortDir: String? = nil
    ) async throws(Slack.Failure) -> SlackContracts2.Search.Reply.Messages {
        try await self.contract.search.messages(SlackContracts2.Search.Request.MessagesQuery(query: query, count: count, highlight: highlight, page: page, sort: sort, sortDir: sortDir))
    }
}
