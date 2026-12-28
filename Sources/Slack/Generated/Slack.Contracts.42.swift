public import Slack_Contracts_2
public import Slack_Types

extension Slack.Path.Files {
    public struct Remote: Sendable {
        package let contract: SlackContracts.API
    }
}

extension Slack.Path.Files {
    public var remote: Slack.Path.Files.Remote { .init(contract: contract) }
}

extension Slack.Path.Files.Remote {
    public func add(
        externalId: String? = nil,
        title: String? = nil,
        filetype: String? = nil,
        externalUrl: String? = nil,
        previewImage: String? = nil,
        indexableFileContents: String? = nil
    ) async throws(Slack.Failure) -> SlackContracts2.Files.Remote.Reply.Add {
        try await self.contract.files.remote.add(
            SlackContracts2.Files.Remote.Request.Add(
                externalId: externalId,
                title: title,
                filetype: filetype,
                externalUrl: externalUrl,
                previewImage: previewImage,
                indexableFileContents: indexableFileContents
            )
        )
    }

    public func info(file: String? = nil, externalId: String? = nil) async throws(Slack.Failure) -> SlackContracts2.Files.Remote.Reply.Info {
        try await self.contract.files.remote.info(SlackContracts2.Files.Remote.Request.InfoQuery(file: file, externalId: externalId))
    }

    public func list(
        channel: String? = nil,
        tsFrom: Double? = nil,
        tsTo: Double? = nil,
        limit: Int64? = nil,
        cursor: String? = nil
    ) async throws(Slack.Failure) -> SlackContracts2.Files.Remote.Reply.List {
        try await self.contract.files.remote.list(SlackContracts2.Files.Remote.Request.ListQuery(channel: channel, tsFrom: tsFrom, tsTo: tsTo, limit: limit, cursor: cursor))
    }

    public func remove(file: String? = nil, externalId: String? = nil) async throws(Slack.Failure) -> SlackContracts2.Files.Remote.Reply.Remove {
        try await self.contract.files.remote.remove(SlackContracts2.Files.Remote.Request.Remove(file: file, externalId: externalId))
    }

    public func share(file: String? = nil, externalId: String? = nil, channels: String? = nil) async throws(Slack.Failure) -> SlackContracts2.Files.Remote.Reply.Share {
        try await self.contract.files.remote.share(SlackContracts2.Files.Remote.Request.ShareQuery(file: file, externalId: externalId, channels: channels))
    }

    public func update(
        file: String? = nil,
        externalId: String? = nil,
        title: String? = nil,
        filetype: String? = nil,
        externalUrl: String? = nil,
        previewImage: String? = nil,
        indexableFileContents: String? = nil
    ) async throws(Slack.Failure) -> SlackContracts2.Files.Remote.Reply.Update {
        try await self.contract.files.remote.update(
            SlackContracts2.Files.Remote.Request.Update(
                file: file,
                externalId: externalId,
                title: title,
                filetype: filetype,
                externalUrl: externalUrl,
                previewImage: previewImage,
                indexableFileContents: indexableFileContents
            )
        )
    }
}
