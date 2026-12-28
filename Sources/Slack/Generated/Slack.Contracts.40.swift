public import Slack_Contracts_2
public import Slack_Types

extension Slack.Path {
    public struct Files: Sendable {
        package let contract: SlackContracts.API
    }
}

extension Slack.Path {
    public var files: Slack.Path.Files { .init(contract: contract) }
}

extension Slack.Path.Files {
    public func delete(file: String? = nil) async throws(Slack.Failure) -> SlackContracts2.Files.Reply.Delete {
        try await self.contract.files.delete(SlackContracts2.Files.Request.Delete(file: file))
    }

    public func info(file: String? = nil, count: String? = nil, page: String? = nil, limit: Int64? = nil, cursor: String? = nil) async throws(Slack.Failure) -> SlackContracts2.Files.Reply.Info {
        try await self.contract.files.info(SlackContracts2.Files.Request.InfoQuery(file: file, count: count, page: page, limit: limit, cursor: cursor))
    }

    public func list(
        user: String? = nil,
        channel: String? = nil,
        tsFrom: Double? = nil,
        tsTo: Double? = nil,
        types: String? = nil,
        count: String? = nil,
        page: String? = nil,
        showFilesHiddenByLimit: Bool? = nil
    ) async throws(Slack.Failure) -> SlackContracts2.Files.Reply.List {
        try await self.contract.files.list(
            SlackContracts2.Files.Request.ListQuery(user: user, channel: channel, tsFrom: tsFrom, tsTo: tsTo, types: types, count: count, page: page, showFilesHiddenByLimit: showFilesHiddenByLimit)
        )
    }

    public func revokePublicURL(file: String? = nil) async throws(Slack.Failure) -> SlackContracts2.Files.Reply.RevokePublicURL {
        try await self.contract.files.revokePublicURL(SlackContracts2.Files.Request.RevokePublicURL(file: file))
    }

    public func sharedPublicURL(file: String? = nil) async throws(Slack.Failure) -> SlackContracts2.Files.Reply.SharedPublicURL {
        try await self.contract.files.sharedPublicURL(SlackContracts2.Files.Request.SharedPublicURL(file: file))
    }

    public func upload(
        file: String? = nil,
        content: String? = nil,
        filetype: String? = nil,
        filename: String? = nil,
        title: String? = nil,
        initialComment: String? = nil,
        channels: String? = nil,
        threadTs: Double? = nil
    ) async throws(Slack.Failure) -> SlackContracts2.Files.Reply.Upload {
        try await self.contract.files.upload(
            SlackContracts2.Files.Request.Upload(
                file: file,
                content: content,
                filetype: filetype,
                filename: filename,
                title: title,
                initialComment: initialComment,
                channels: channels,
                threadTs: threadTs
            )
        )
    }
}
