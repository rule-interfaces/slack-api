#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Slack_Contracts_2
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("SlackContracts2.Conversations.Archive.route", expected: 3) { Benchmark.consume(SlackContracts2.Conversations.Archive.route) }
            Self.record("SlackContracts2.Conversations.Close.route", expected: 3) { Benchmark.consume(SlackContracts2.Conversations.Close.route) }
            Self.record("SlackContracts2.Conversations.Create.route", expected: 3) { Benchmark.consume(SlackContracts2.Conversations.Create.route) }
            Self.record("SlackContracts2.Conversations.History.route", expected: 3) { Benchmark.consume(SlackContracts2.Conversations.History.route) }
            Self.record("SlackContracts2.Conversations.Info.route", expected: 3) { Benchmark.consume(SlackContracts2.Conversations.Info.route) }
            Self.record("SlackContracts2.Conversations.Invite.route", expected: 3) { Benchmark.consume(SlackContracts2.Conversations.Invite.route) }
            Self.record("SlackContracts2.Conversations.Join.route", expected: 3) { Benchmark.consume(SlackContracts2.Conversations.Join.route) }
            Self.record("SlackContracts2.Conversations.Kick.route", expected: 3) { Benchmark.consume(SlackContracts2.Conversations.Kick.route) }
            Self.record("SlackContracts2.Conversations.Leave.route", expected: 3) { Benchmark.consume(SlackContracts2.Conversations.Leave.route) }
            Self.record("SlackContracts2.Conversations.List.route", expected: 3) { Benchmark.consume(SlackContracts2.Conversations.List.route) }
            Self.record("SlackContracts2.Conversations.Mark.route", expected: 3) { Benchmark.consume(SlackContracts2.Conversations.Mark.route) }
            Self.record("SlackContracts2.Conversations.Members.route", expected: 3) { Benchmark.consume(SlackContracts2.Conversations.Members.route) }
            Self.record("SlackContracts2.Conversations.Open.route", expected: 3) { Benchmark.consume(SlackContracts2.Conversations.Open.route) }
            Self.record("SlackContracts2.Conversations.Rename.route", expected: 3) { Benchmark.consume(SlackContracts2.Conversations.Rename.route) }
            Self.record("SlackContracts2.Conversations.Replies.route", expected: 3) { Benchmark.consume(SlackContracts2.Conversations.Replies.route) }
            Self.record("SlackContracts2.Conversations.SetPurpose.route", expected: 3) { Benchmark.consume(SlackContracts2.Conversations.SetPurpose.route) }
            Self.record("SlackContracts2.Conversations.SetTopic.route", expected: 3) { Benchmark.consume(SlackContracts2.Conversations.SetTopic.route) }
            Self.record("SlackContracts2.Conversations.Unarchive.route", expected: 3) { Benchmark.consume(SlackContracts2.Conversations.Unarchive.route) }
            Self.record("SlackContracts2.Dialog.Open.route", expected: 2) { Benchmark.consume(SlackContracts2.Dialog.Open.route) }
            Self.record("SlackContracts2.Dnd.EndDnd.route", expected: 2) { Benchmark.consume(SlackContracts2.Dnd.EndDnd.route) }
            Self.record("SlackContracts2.Dnd.EndSnooze.route", expected: 2) { Benchmark.consume(SlackContracts2.Dnd.EndSnooze.route) }
            Self.record("SlackContracts2.Dnd.Info.route", expected: 2) { Benchmark.consume(SlackContracts2.Dnd.Info.route) }
            Self.record("SlackContracts2.Dnd.SetSnooze.route", expected: 2) { Benchmark.consume(SlackContracts2.Dnd.SetSnooze.route) }
            Self.record("SlackContracts2.Dnd.TeamInfo.route", expected: 2) { Benchmark.consume(SlackContracts2.Dnd.TeamInfo.route) }
            Self.record("SlackContracts2.Emoji.List.route", expected: 2) { Benchmark.consume(SlackContracts2.Emoji.List.route) }
            Self.record("SlackContracts2.Files.Comments.Delete.route", expected: 3) { Benchmark.consume(SlackContracts2.Files.Comments.Delete.route) }
            Self.record("SlackContracts2.Files.Remote.Add.route", expected: 3) { Benchmark.consume(SlackContracts2.Files.Remote.Add.route) }
            Self.record("SlackContracts2.Files.Remote.Info.route", expected: 3) { Benchmark.consume(SlackContracts2.Files.Remote.Info.route) }
            Self.record("SlackContracts2.Files.Remote.List.route", expected: 3) { Benchmark.consume(SlackContracts2.Files.Remote.List.route) }
            Self.record("SlackContracts2.Files.Remote.Remove.route", expected: 3) { Benchmark.consume(SlackContracts2.Files.Remote.Remove.route) }
            Self.record("SlackContracts2.Files.Remote.Share.route", expected: 3) { Benchmark.consume(SlackContracts2.Files.Remote.Share.route) }
            Self.record("SlackContracts2.Files.Remote.Update.route", expected: 3) { Benchmark.consume(SlackContracts2.Files.Remote.Update.route) }
            Self.record("SlackContracts2.Files.Delete.route", expected: 2) { Benchmark.consume(SlackContracts2.Files.Delete.route) }
            Self.record("SlackContracts2.Files.Info.route", expected: 2) { Benchmark.consume(SlackContracts2.Files.Info.route) }
            Self.record("SlackContracts2.Files.List.route", expected: 2) { Benchmark.consume(SlackContracts2.Files.List.route) }
            Self.record("SlackContracts2.Files.RevokePublicURL.route", expected: 3) { Benchmark.consume(SlackContracts2.Files.RevokePublicURL.route) }
            Self.record("SlackContracts2.Files.SharedPublicURL.route", expected: 3) { Benchmark.consume(SlackContracts2.Files.SharedPublicURL.route) }
            Self.record("SlackContracts2.Files.Upload.route", expected: 2) { Benchmark.consume(SlackContracts2.Files.Upload.route) }
            Self.record("SlackContracts2.Migration.Exchange.route", expected: 3) { Benchmark.consume(SlackContracts2.Migration.Exchange.route) }
            Self.record("SlackContracts2.Oauth.V2.Access.route", expected: 2) { Benchmark.consume(SlackContracts2.Oauth.V2.Access.route) }
            Self.record("SlackContracts2.Oauth.Access.route", expected: 2) { Benchmark.consume(SlackContracts2.Oauth.Access.route) }
            Self.record("SlackContracts2.Oauth.Token.route", expected: 2) { Benchmark.consume(SlackContracts2.Oauth.Token.route) }
            Self.record("SlackContracts2.Pins.Add.route", expected: 2) { Benchmark.consume(SlackContracts2.Pins.Add.route) }
            Self.record("SlackContracts2.Pins.List.route", expected: 2) { Benchmark.consume(SlackContracts2.Pins.List.route) }
            Self.record("SlackContracts2.Pins.Remove.route", expected: 2) { Benchmark.consume(SlackContracts2.Pins.Remove.route) }
            Self.record("SlackContracts2.Reactions.Add.route", expected: 2) { Benchmark.consume(SlackContracts2.Reactions.Add.route) }
            Self.record("SlackContracts2.Reactions.Get.route", expected: 2) { Benchmark.consume(SlackContracts2.Reactions.Get.route) }
            Self.record("SlackContracts2.Reactions.List.route", expected: 2) { Benchmark.consume(SlackContracts2.Reactions.List.route) }
            Self.record("SlackContracts2.Reactions.Remove.route", expected: 3) { Benchmark.consume(SlackContracts2.Reactions.Remove.route) }
            Self.record("SlackContracts2.Reminders.Add.route", expected: 2) { Benchmark.consume(SlackContracts2.Reminders.Add.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("SlackContracts2.Reminders.Complete.route", expected: 3) { Benchmark.consume(SlackContracts2.Reminders.Complete.route) }
            Self.record("SlackContracts2.Reminders.Delete.route", expected: 3) { Benchmark.consume(SlackContracts2.Reminders.Delete.route) }
            Self.record("SlackContracts2.Reminders.Info.route", expected: 2) { Benchmark.consume(SlackContracts2.Reminders.Info.route) }
            Self.record("SlackContracts2.Reminders.List.route", expected: 2) { Benchmark.consume(SlackContracts2.Reminders.List.route) }
            Self.record("SlackContracts2.Rtm.Connect.route", expected: 2) { Benchmark.consume(SlackContracts2.Rtm.Connect.route) }
            Self.record("SlackContracts2.Search.Messages.route", expected: 2) { Benchmark.consume(SlackContracts2.Search.Messages.route) }
            Self.record("SlackContracts2.Stars.Add.route", expected: 2) { Benchmark.consume(SlackContracts2.Stars.Add.route) }
            Self.record("SlackContracts2.Stars.List.route", expected: 2) { Benchmark.consume(SlackContracts2.Stars.List.route) }
            Self.record("SlackContracts2.Stars.Remove.route", expected: 2) { Benchmark.consume(SlackContracts2.Stars.Remove.route) }
            Self.record("SlackContracts2.Team.Profile.Get.route", expected: 3) { Benchmark.consume(SlackContracts2.Team.Profile.Get.route) }
            Self.record("SlackContracts2.Team.AccessLogs.route", expected: 2) { Benchmark.consume(SlackContracts2.Team.AccessLogs.route) }
            Self.record("SlackContracts2.Team.BillableInfo.route", expected: 3) { Benchmark.consume(SlackContracts2.Team.BillableInfo.route) }
            Self.record("SlackContracts2.Team.Info.route", expected: 2) { Benchmark.consume(SlackContracts2.Team.Info.route) }
            Self.record("SlackContracts2.Team.IntegrationLogs.route", expected: 3) { Benchmark.consume(SlackContracts2.Team.IntegrationLogs.route) }
            Self.record("SlackContracts2.Usergroups.Users.List.route", expected: 3) { Benchmark.consume(SlackContracts2.Usergroups.Users.List.route) }
            Self.record("SlackContracts2.Usergroups.Users.Update.route", expected: 3) { Benchmark.consume(SlackContracts2.Usergroups.Users.Update.route) }
            Self.record("SlackContracts2.Usergroups.Create.route", expected: 3) { Benchmark.consume(SlackContracts2.Usergroups.Create.route) }
            Self.record("SlackContracts2.Usergroups.Disable.route", expected: 3) { Benchmark.consume(SlackContracts2.Usergroups.Disable.route) }
            Self.record("SlackContracts2.Usergroups.Enable.route", expected: 3) { Benchmark.consume(SlackContracts2.Usergroups.Enable.route) }
            Self.record("SlackContracts2.Usergroups.List.route", expected: 2) { Benchmark.consume(SlackContracts2.Usergroups.List.route) }
            Self.record("SlackContracts2.Usergroups.Update.route", expected: 3) { Benchmark.consume(SlackContracts2.Usergroups.Update.route) }
            Self.record("SlackContracts2.Users.Profile.Get.route", expected: 3) { Benchmark.consume(SlackContracts2.Users.Profile.Get.route) }
            Self.record("SlackContracts2.Users.Profile.Set.route", expected: 3) { Benchmark.consume(SlackContracts2.Users.Profile.Set.route) }
            Self.record("SlackContracts2.Users.Conversations.route", expected: 3) { Benchmark.consume(SlackContracts2.Users.Conversations.route) }
            Self.record("SlackContracts2.Users.DeletePhoto.route", expected: 3) { Benchmark.consume(SlackContracts2.Users.DeletePhoto.route) }
            Self.record("SlackContracts2.Users.GetPresence.route", expected: 3) { Benchmark.consume(SlackContracts2.Users.GetPresence.route) }
            Self.record("SlackContracts2.Users.Identity.route", expected: 2) { Benchmark.consume(SlackContracts2.Users.Identity.route) }
            Self.record("SlackContracts2.Users.Info.route", expected: 2) { Benchmark.consume(SlackContracts2.Users.Info.route) }
            Self.record("SlackContracts2.Users.List.route", expected: 2) { Benchmark.consume(SlackContracts2.Users.List.route) }
            Self.record("SlackContracts2.Users.LookupByEmail.route", expected: 3) { Benchmark.consume(SlackContracts2.Users.LookupByEmail.route) }
            Self.record("SlackContracts2.Users.SetActive.route", expected: 2) { Benchmark.consume(SlackContracts2.Users.SetActive.route) }
            Self.record("SlackContracts2.Users.SetPhoto.route", expected: 2) { Benchmark.consume(SlackContracts2.Users.SetPhoto.route) }
            Self.record("SlackContracts2.Users.SetPresence.route", expected: 3) { Benchmark.consume(SlackContracts2.Users.SetPresence.route) }
            Self.record("SlackContracts2.Views.Open.route", expected: 2) { Benchmark.consume(SlackContracts2.Views.Open.route) }
            Self.record("SlackContracts2.Views.Publish.route", expected: 2) { Benchmark.consume(SlackContracts2.Views.Publish.route) }
            Self.record("SlackContracts2.Views.Push.route", expected: 2) { Benchmark.consume(SlackContracts2.Views.Push.route) }
            Self.record("SlackContracts2.Views.Update.route", expected: 2) { Benchmark.consume(SlackContracts2.Views.Update.route) }
        }
    }
#endif
