public import Slack_Contracts_2
public import Slack_Types

extension Slack.Path.Files {
    public struct Comments: Sendable {
        package let contract: SlackContracts.API
    }
}

extension Slack.Path.Files {
    public var comments: Slack.Path.Files.Comments { .init(contract: contract) }
}

extension Slack.Path.Files.Comments {
    public func delete(file: String? = nil, id: String? = nil) async throws(Slack.Failure) -> SlackContracts2.Files.Comments.Reply.Delete {
        try await self.contract.files.comments.delete(SlackContracts2.Files.Comments.Request.Delete(file: file, id: id))
    }
}
