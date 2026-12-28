public import Slack_Contracts_1
public import Slack_Types

extension Slack.Path {
    public struct Chat: Sendable {
        package let contract: SlackContracts.API
    }
}

extension Slack.Path {
    public var chat: Slack.Path.Chat { .init(contract: contract) }
}

extension Slack.Path.Chat {
    public func delete(ts: Double? = nil, channel: String? = nil, asUser: Bool? = nil) async throws(Slack.Failure) -> SlackContracts1.Chat.Reply.Delete {
        try await self.contract.chat.delete(SlackContracts1.Chat.Request.Delete(ts: ts, channel: channel, asUser: asUser))
    }

    public func deleteScheduledMessage(channel: String, scheduledMessageId: String, asUser: Bool? = nil) async throws(Slack.Failure) -> SlackContracts1.Chat.Reply.DeleteScheduledMessage {
        try await self.contract.chat.deleteScheduledMessage(SlackContracts1.Chat.Request.DeleteScheduledMessage(channel: channel, scheduledMessageId: scheduledMessageId, asUser: asUser))
    }

    public func getPermalink(channel: String, messageTs: String) async throws(Slack.Failure) -> SlackContracts1.Chat.Reply.GetPermalink {
        try await self.contract.chat.getPermalink(SlackContracts1.Chat.Request.GetPermalinkQuery(channel: channel, messageTs: messageTs))
    }

    public func meMessage(channel: String? = nil, text: String? = nil) async throws(Slack.Failure) -> SlackContracts1.Chat.Reply.MeMessage {
        try await self.contract.chat.meMessage(SlackContracts1.Chat.Request.MeMessage(channel: channel, text: text))
    }

    public func postEphemeral(
        channel: String,
        user: String,
        asUser: Bool? = nil,
        attachments: String? = nil,
        blocks: String? = nil,
        iconEmoji: String? = nil,
        iconUrl: String? = nil,
        linkNames: Bool? = nil,
        parse: String? = nil,
        text: String? = nil,
        threadTs: String? = nil,
        username: String? = nil
    ) async throws(Slack.Failure) -> SlackContracts1.Chat.Reply.PostEphemeral {
        try await self.contract.chat.postEphemeral(
            SlackContracts1.Chat.Request.PostEphemeral(
                channel: channel,
                user: user,
                asUser: asUser,
                attachments: attachments,
                blocks: blocks,
                iconEmoji: iconEmoji,
                iconUrl: iconUrl,
                linkNames: linkNames,
                parse: parse,
                text: text,
                threadTs: threadTs,
                username: username
            )
        )
    }

    public func postMessage(
        channel: String,
        asUser: String? = nil,
        attachments: String? = nil,
        blocks: String? = nil,
        iconEmoji: String? = nil,
        iconUrl: String? = nil,
        linkNames: Bool? = nil,
        mrkdwn: Bool? = nil,
        parse: String? = nil,
        replyBroadcast: Bool? = nil,
        text: String? = nil,
        threadTs: String? = nil,
        unfurlLinks: Bool? = nil,
        unfurlMedia: Bool? = nil,
        username: String? = nil
    ) async throws(Slack.Failure) -> SlackContracts1.Chat.Reply.PostMessage {
        try await self.contract.chat.postMessage(
            SlackContracts1.Chat.Request.PostMessage(
                channel: channel,
                asUser: asUser,
                attachments: attachments,
                blocks: blocks,
                iconEmoji: iconEmoji,
                iconUrl: iconUrl,
                linkNames: linkNames,
                mrkdwn: mrkdwn,
                parse: parse,
                replyBroadcast: replyBroadcast,
                text: text,
                threadTs: threadTs,
                unfurlLinks: unfurlLinks,
                unfurlMedia: unfurlMedia,
                username: username
            )
        )
    }

    public func scheduleMessage(
        channel: String? = nil,
        text: String? = nil,
        postAt: String? = nil,
        parse: String? = nil,
        asUser: Bool? = nil,
        linkNames: Bool? = nil,
        attachments: String? = nil,
        blocks: String? = nil,
        unfurlLinks: Bool? = nil,
        unfurlMedia: Bool? = nil,
        threadTs: Double? = nil,
        replyBroadcast: Bool? = nil
    ) async throws(Slack.Failure) -> SlackContracts1.Chat.Reply.ScheduleMessage {
        try await self.contract.chat.scheduleMessage(
            SlackContracts1.Chat.Request.ScheduleMessage(
                channel: channel,
                text: text,
                postAt: postAt,
                parse: parse,
                asUser: asUser,
                linkNames: linkNames,
                attachments: attachments,
                blocks: blocks,
                unfurlLinks: unfurlLinks,
                unfurlMedia: unfurlMedia,
                threadTs: threadTs,
                replyBroadcast: replyBroadcast
            )
        )
    }

    public func unfurl(
        channel: String,
        ts: String,
        unfurls: String? = nil,
        userAuthMessage: String? = nil,
        userAuthRequired: Bool? = nil,
        userAuthUrl: String? = nil
    ) async throws(Slack.Failure) -> SlackContracts1.Chat.Reply.Unfurl {
        try await self.contract.chat.unfurl(
            SlackContracts1.Chat.Request.Unfurl(channel: channel, ts: ts, unfurls: unfurls, userAuthMessage: userAuthMessage, userAuthRequired: userAuthRequired, userAuthUrl: userAuthUrl)
        )
    }

    public func update(
        channel: String,
        ts: String,
        asUser: String? = nil,
        attachments: String? = nil,
        blocks: String? = nil,
        linkNames: String? = nil,
        parse: String? = nil,
        text: String? = nil
    ) async throws(Slack.Failure) -> SlackContracts1.Chat.Reply.Update {
        try await self.contract.chat.update(
            SlackContracts1.Chat.Request.Update(channel: channel, ts: ts, asUser: asUser, attachments: attachments, blocks: blocks, linkNames: linkNames, parse: parse, text: text)
        )
    }
}
