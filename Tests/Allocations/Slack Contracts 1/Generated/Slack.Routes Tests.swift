#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Slack_Contracts_1
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("SlackContracts1.Admin.Apps.Approved.List.route", expected: 3) { Benchmark.consume(SlackContracts1.Admin.Apps.Approved.List.route) }
            Self.record("SlackContracts1.Admin.Apps.Requests.List.route", expected: 3) { Benchmark.consume(SlackContracts1.Admin.Apps.Requests.List.route) }
            Self.record("SlackContracts1.Admin.Apps.Restricted.List.route", expected: 3) { Benchmark.consume(SlackContracts1.Admin.Apps.Restricted.List.route) }
            Self.record("SlackContracts1.Admin.Apps.Approve.route", expected: 3) { Benchmark.consume(SlackContracts1.Admin.Apps.Approve.route) }
            Self.record("SlackContracts1.Admin.Apps.Restrict.route", expected: 3) { Benchmark.consume(SlackContracts1.Admin.Apps.Restrict.route) }
            Self.record("SlackContracts1.Admin.Conversations.Ekm.ListOriginalConnectedChannelInfo.route", expected: 3) {
                Benchmark.consume(SlackContracts1.Admin.Conversations.Ekm.ListOriginalConnectedChannelInfo.route)
            }
            Self.record("SlackContracts1.Admin.Conversations.RestrictAccess.AddGroup.route", expected: 3) { Benchmark.consume(SlackContracts1.Admin.Conversations.RestrictAccess.AddGroup.route) }
            Self.record("SlackContracts1.Admin.Conversations.RestrictAccess.ListGroups.route", expected: 3) { Benchmark.consume(SlackContracts1.Admin.Conversations.RestrictAccess.ListGroups.route) }
            Self.record("SlackContracts1.Admin.Conversations.RestrictAccess.RemoveGroup.route", expected: 3) {
                Benchmark.consume(SlackContracts1.Admin.Conversations.RestrictAccess.RemoveGroup.route)
            }
            Self.record("SlackContracts1.Admin.Conversations.Archive.route", expected: 3) { Benchmark.consume(SlackContracts1.Admin.Conversations.Archive.route) }
            Self.record("SlackContracts1.Admin.Conversations.ConvertToPrivate.route", expected: 3) { Benchmark.consume(SlackContracts1.Admin.Conversations.ConvertToPrivate.route) }
            Self.record("SlackContracts1.Admin.Conversations.Create.route", expected: 3) { Benchmark.consume(SlackContracts1.Admin.Conversations.Create.route) }
            Self.record("SlackContracts1.Admin.Conversations.Delete.route", expected: 3) { Benchmark.consume(SlackContracts1.Admin.Conversations.Delete.route) }
            Self.record("SlackContracts1.Admin.Conversations.DisconnectShared.route", expected: 3) { Benchmark.consume(SlackContracts1.Admin.Conversations.DisconnectShared.route) }
            Self.record("SlackContracts1.Admin.Conversations.GetConversationPrefs.route", expected: 3) { Benchmark.consume(SlackContracts1.Admin.Conversations.GetConversationPrefs.route) }
            Self.record("SlackContracts1.Admin.Conversations.GetTeams.route", expected: 3) { Benchmark.consume(SlackContracts1.Admin.Conversations.GetTeams.route) }
            Self.record("SlackContracts1.Admin.Conversations.Invite.route", expected: 3) { Benchmark.consume(SlackContracts1.Admin.Conversations.Invite.route) }
            Self.record("SlackContracts1.Admin.Conversations.Rename.route", expected: 3) { Benchmark.consume(SlackContracts1.Admin.Conversations.Rename.route) }
            Self.record("SlackContracts1.Admin.Conversations.Search.route", expected: 3) { Benchmark.consume(SlackContracts1.Admin.Conversations.Search.route) }
            Self.record("SlackContracts1.Admin.Conversations.SetConversationPrefs.route", expected: 3) { Benchmark.consume(SlackContracts1.Admin.Conversations.SetConversationPrefs.route) }
            Self.record("SlackContracts1.Admin.Conversations.SetTeams.route", expected: 3) { Benchmark.consume(SlackContracts1.Admin.Conversations.SetTeams.route) }
            Self.record("SlackContracts1.Admin.Conversations.Unarchive.route", expected: 3) { Benchmark.consume(SlackContracts1.Admin.Conversations.Unarchive.route) }
            Self.record("SlackContracts1.Admin.Emoji.Add.route", expected: 2) { Benchmark.consume(SlackContracts1.Admin.Emoji.Add.route) }
            Self.record("SlackContracts1.Admin.Emoji.AddAlias.route", expected: 3) { Benchmark.consume(SlackContracts1.Admin.Emoji.AddAlias.route) }
            Self.record("SlackContracts1.Admin.Emoji.List.route", expected: 3) { Benchmark.consume(SlackContracts1.Admin.Emoji.List.route) }
            Self.record("SlackContracts1.Admin.Emoji.Remove.route", expected: 3) { Benchmark.consume(SlackContracts1.Admin.Emoji.Remove.route) }
            Self.record("SlackContracts1.Admin.Emoji.Rename.route", expected: 3) { Benchmark.consume(SlackContracts1.Admin.Emoji.Rename.route) }
            Self.record("SlackContracts1.Admin.InviteRequests.Approved.List.route", expected: 3) { Benchmark.consume(SlackContracts1.Admin.InviteRequests.Approved.List.route) }
            Self.record("SlackContracts1.Admin.InviteRequests.Denied.List.route", expected: 3) { Benchmark.consume(SlackContracts1.Admin.InviteRequests.Denied.List.route) }
            Self.record("SlackContracts1.Admin.InviteRequests.Approve.route", expected: 3) { Benchmark.consume(SlackContracts1.Admin.InviteRequests.Approve.route) }
            Self.record("SlackContracts1.Admin.InviteRequests.Deny.route", expected: 3) { Benchmark.consume(SlackContracts1.Admin.InviteRequests.Deny.route) }
            Self.record("SlackContracts1.Admin.InviteRequests.List.route", expected: 3) { Benchmark.consume(SlackContracts1.Admin.InviteRequests.List.route) }
            Self.record("SlackContracts1.Admin.Teams.Admins.List.route", expected: 3) { Benchmark.consume(SlackContracts1.Admin.Teams.Admins.List.route) }
            Self.record("SlackContracts1.Admin.Teams.Owners.List.route", expected: 3) { Benchmark.consume(SlackContracts1.Admin.Teams.Owners.List.route) }
            Self.record("SlackContracts1.Admin.Teams.Settings.Info.route", expected: 3) { Benchmark.consume(SlackContracts1.Admin.Teams.Settings.Info.route) }
            Self.record("SlackContracts1.Admin.Teams.Settings.SetDefaultChannels.route", expected: 3) { Benchmark.consume(SlackContracts1.Admin.Teams.Settings.SetDefaultChannels.route) }
            Self.record("SlackContracts1.Admin.Teams.Settings.SetDescription.route", expected: 3) { Benchmark.consume(SlackContracts1.Admin.Teams.Settings.SetDescription.route) }
            Self.record("SlackContracts1.Admin.Teams.Settings.SetDiscoverability.route", expected: 3) { Benchmark.consume(SlackContracts1.Admin.Teams.Settings.SetDiscoverability.route) }
            Self.record("SlackContracts1.Admin.Teams.Settings.SetIcon.route", expected: 3) { Benchmark.consume(SlackContracts1.Admin.Teams.Settings.SetIcon.route) }
            Self.record("SlackContracts1.Admin.Teams.Settings.SetName.route", expected: 3) { Benchmark.consume(SlackContracts1.Admin.Teams.Settings.SetName.route) }
            Self.record("SlackContracts1.Admin.Teams.Create.route", expected: 3) { Benchmark.consume(SlackContracts1.Admin.Teams.Create.route) }
            Self.record("SlackContracts1.Admin.Teams.List.route", expected: 3) { Benchmark.consume(SlackContracts1.Admin.Teams.List.route) }
            Self.record("SlackContracts1.Admin.Usergroups.AddChannels.route", expected: 3) { Benchmark.consume(SlackContracts1.Admin.Usergroups.AddChannels.route) }
            Self.record("SlackContracts1.Admin.Usergroups.AddTeams.route", expected: 3) { Benchmark.consume(SlackContracts1.Admin.Usergroups.AddTeams.route) }
            Self.record("SlackContracts1.Admin.Usergroups.ListChannels.route", expected: 3) { Benchmark.consume(SlackContracts1.Admin.Usergroups.ListChannels.route) }
            Self.record("SlackContracts1.Admin.Usergroups.RemoveChannels.route", expected: 3) { Benchmark.consume(SlackContracts1.Admin.Usergroups.RemoveChannels.route) }
            Self.record("SlackContracts1.Admin.Users.Session.Invalidate.route", expected: 3) { Benchmark.consume(SlackContracts1.Admin.Users.Session.Invalidate.route) }
            Self.record("SlackContracts1.Admin.Users.Session.Reset.route", expected: 3) { Benchmark.consume(SlackContracts1.Admin.Users.Session.Reset.route) }
            Self.record("SlackContracts1.Admin.Users.Assign.route", expected: 3) { Benchmark.consume(SlackContracts1.Admin.Users.Assign.route) }
            Self.record("SlackContracts1.Admin.Users.Invite.route", expected: 3) { Benchmark.consume(SlackContracts1.Admin.Users.Invite.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("SlackContracts1.Admin.Users.List.route", expected: 3) { Benchmark.consume(SlackContracts1.Admin.Users.List.route) }
            Self.record("SlackContracts1.Admin.Users.Remove.route", expected: 3) { Benchmark.consume(SlackContracts1.Admin.Users.Remove.route) }
            Self.record("SlackContracts1.Admin.Users.SetAdmin.route", expected: 3) { Benchmark.consume(SlackContracts1.Admin.Users.SetAdmin.route) }
            Self.record("SlackContracts1.Admin.Users.SetExpiration.route", expected: 3) { Benchmark.consume(SlackContracts1.Admin.Users.SetExpiration.route) }
            Self.record("SlackContracts1.Admin.Users.SetOwner.route", expected: 3) { Benchmark.consume(SlackContracts1.Admin.Users.SetOwner.route) }
            Self.record("SlackContracts1.Admin.Users.SetRegular.route", expected: 3) { Benchmark.consume(SlackContracts1.Admin.Users.SetRegular.route) }
            Self.record("SlackContracts1.Api.Test.route", expected: 2) { Benchmark.consume(SlackContracts1.Api.Test.route) }
            Self.record("SlackContracts1.Apps.Event.Authorizations.List.route", expected: 3) { Benchmark.consume(SlackContracts1.Apps.Event.Authorizations.List.route) }
            Self.record("SlackContracts1.Apps.Permissions.Resources.List.route", expected: 3) { Benchmark.consume(SlackContracts1.Apps.Permissions.Resources.List.route) }
            Self.record("SlackContracts1.Apps.Permissions.Scopes.List.route", expected: 3) { Benchmark.consume(SlackContracts1.Apps.Permissions.Scopes.List.route) }
            Self.record("SlackContracts1.Apps.Permissions.Users.List.route", expected: 3) { Benchmark.consume(SlackContracts1.Apps.Permissions.Users.List.route) }
            Self.record("SlackContracts1.Apps.Permissions.Users.Request.route", expected: 3) { Benchmark.consume(SlackContracts1.Apps.Permissions.Users.Request.route) }
            Self.record("SlackContracts1.Apps.Permissions.Info.route", expected: 3) { Benchmark.consume(SlackContracts1.Apps.Permissions.Info.route) }
            Self.record("SlackContracts1.Apps.Permissions.Request.route", expected: 3) { Benchmark.consume(SlackContracts1.Apps.Permissions.Request.route) }
            Self.record("SlackContracts1.Apps.Uninstall.route", expected: 2) { Benchmark.consume(SlackContracts1.Apps.Uninstall.route) }
            Self.record("SlackContracts1.Auth.Revoke.route", expected: 2) { Benchmark.consume(SlackContracts1.Auth.Revoke.route) }
            Self.record("SlackContracts1.Auth.Test.route", expected: 2) { Benchmark.consume(SlackContracts1.Auth.Test.route) }
            Self.record("SlackContracts1.Bots.Info.route", expected: 2) { Benchmark.consume(SlackContracts1.Bots.Info.route) }
            Self.record("SlackContracts1.Calls.Participants.Add.route", expected: 3) { Benchmark.consume(SlackContracts1.Calls.Participants.Add.route) }
            Self.record("SlackContracts1.Calls.Participants.Remove.route", expected: 3) { Benchmark.consume(SlackContracts1.Calls.Participants.Remove.route) }
            Self.record("SlackContracts1.Calls.Add.route", expected: 2) { Benchmark.consume(SlackContracts1.Calls.Add.route) }
            Self.record("SlackContracts1.Calls.End.route", expected: 2) { Benchmark.consume(SlackContracts1.Calls.End.route) }
            Self.record("SlackContracts1.Calls.Info.route", expected: 2) { Benchmark.consume(SlackContracts1.Calls.Info.route) }
            Self.record("SlackContracts1.Calls.Update.route", expected: 2) { Benchmark.consume(SlackContracts1.Calls.Update.route) }
            Self.record("SlackContracts1.Chat.ScheduledMessages.List.route", expected: 3) { Benchmark.consume(SlackContracts1.Chat.ScheduledMessages.List.route) }
            Self.record("SlackContracts1.Chat.Delete.route", expected: 2) { Benchmark.consume(SlackContracts1.Chat.Delete.route) }
            Self.record("SlackContracts1.Chat.DeleteScheduledMessage.route", expected: 3) { Benchmark.consume(SlackContracts1.Chat.DeleteScheduledMessage.route) }
            Self.record("SlackContracts1.Chat.GetPermalink.route", expected: 3) { Benchmark.consume(SlackContracts1.Chat.GetPermalink.route) }
            Self.record("SlackContracts1.Chat.MeMessage.route", expected: 2) { Benchmark.consume(SlackContracts1.Chat.MeMessage.route) }
            Self.record("SlackContracts1.Chat.PostEphemeral.route", expected: 3) { Benchmark.consume(SlackContracts1.Chat.PostEphemeral.route) }
            Self.record("SlackContracts1.Chat.PostMessage.route", expected: 3) { Benchmark.consume(SlackContracts1.Chat.PostMessage.route) }
            Self.record("SlackContracts1.Chat.ScheduleMessage.route", expected: 3) { Benchmark.consume(SlackContracts1.Chat.ScheduleMessage.route) }
            Self.record("SlackContracts1.Chat.Unfurl.route", expected: 2) { Benchmark.consume(SlackContracts1.Chat.Unfurl.route) }
            Self.record("SlackContracts1.Chat.Update.route", expected: 2) { Benchmark.consume(SlackContracts1.Chat.Update.route) }
        }
    }
#endif
