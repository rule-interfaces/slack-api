public import Slack_Contracts_1
public import Slack_Types

extension Slack.Path {
    public struct Calls: Sendable {
        package let contract: SlackContracts.API
    }
}

extension Slack.Path {
    public var calls: Slack.Path.Calls { .init(contract: contract) }
}

extension Slack.Path.Calls {
    public func add(
        externalUniqueId: String,
        joinUrl: String,
        externalDisplayId: String? = nil,
        desktopAppJoinUrl: String? = nil,
        dateStart: Int64? = nil,
        title: String? = nil,
        createdBy: String? = nil,
        users: String? = nil
    ) async throws(Slack.Failure) -> SlackContracts1.Calls.Reply.Add {
        try await self.contract.calls.add(
            SlackContracts1.Calls.Request.Add(
                externalUniqueId: externalUniqueId,
                joinUrl: joinUrl,
                externalDisplayId: externalDisplayId,
                desktopAppJoinUrl: desktopAppJoinUrl,
                dateStart: dateStart,
                title: title,
                createdBy: createdBy,
                users: users
            )
        )
    }

    public func end(id: String, duration: Int64? = nil) async throws(Slack.Failure) -> SlackContracts1.Calls.Reply.End {
        try await self.contract.calls.end(SlackContracts1.Calls.Request.End(id: id, duration: duration))
    }

    public func info(id: String) async throws(Slack.Failure) -> SlackContracts1.Calls.Reply.Info { try await self.contract.calls.info(SlackContracts1.Calls.Request.InfoQuery(id: id)) }

    public func update(id: String, title: String? = nil, joinUrl: String? = nil, desktopAppJoinUrl: String? = nil) async throws(Slack.Failure) -> SlackContracts1.Calls.Reply.Update {
        try await self.contract.calls.update(SlackContracts1.Calls.Request.Update(id: id, title: title, joinUrl: joinUrl, desktopAppJoinUrl: desktopAppJoinUrl))
    }
}
